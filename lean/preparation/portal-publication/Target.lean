import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ (n : ℕ) (H : SimpleGraph (Fin n)),
      let D : Polynomial ℂ :=
        Finset.sum
          ((Finset.univ : Finset (Fin n)).powerset.filter
            (fun S => ∀ v : Fin n, v ∈ S ∨ ∃ u ∈ S, H.Adj v u))
          (fun S => (Polynomial.X : Polynomial ℂ) ^ S.card)
      (∀ z : ℂ, D.eval z = 0 → z.im = 0) →
        ∃ (r t : ℕ) (G : SimpleGraph (Fin r)) (m : Fin r → ℕ),
          (∀ i : Fin r, m i = 1 ∨ m i = 2) ∧
            ∃ e : Fin n ≃ (Fin r ⊕ ((Σ i : Fin r, Fin (m i)) ⊕ Fin t)),
              ∀ u v : Fin n, H.Adj u v ↔
                (match e u, e v with
                | Sum.inl i, Sum.inl j => G.Adj i j
                | Sum.inl i, Sum.inr (Sum.inl leaf) => i = leaf.1
                | Sum.inr (Sum.inl leaf), Sum.inl j => leaf.1 = j
                | _, _ => False)
