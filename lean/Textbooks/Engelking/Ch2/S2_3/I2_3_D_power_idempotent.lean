import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_7

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.D.power-idempotent. For a space `X` and an infinite cardinal `m`, the `m`-th
power of `X^m` is homeomorphic to `X^m`. This follows from the associativity of the Cartesian
product (2.3.7) together with the fact that a power depends only on the cardinality of its index set. -/
theorem homeomorphic_power_power_of_aleph0_le {X : Type u} [TopologicalSpace X]
    {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m) :
    Homeomorphic (Power (Power X m) m) (Power X m) := by
  -- The index set `m.out × m.out` has cardinality `m`, since `m · m = m` for infinite `m`.
  have hprod : Cardinal.mk (m.out × m.out) = m := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_out, Cardinal.mul_eq_self hm]
  -- Blocks: the coordinates `(a, b)` with a fixed first component `a = t`.
  let St : m.out → Set (m.out × m.out) := fun t => {p | p.1 = t}
  have hdisj : ∀ t t' : m.out, t ≠ t' → St t ∩ St t' = ∅ := by
    intro t t' h
    ext p
    constructor
    · rintro ⟨h1, h2⟩
      exact (h ((show p.1 = t from h1).symm.trans (show p.1 = t' from h2))).elim
    · intro h0
      exact h0.elim
  have hcover : ⋃ t : m.out, St t = univ :=
    Set.eq_univ_of_forall fun p => Set.mem_iUnion.mpr ⟨p.1, rfl⟩
  -- Step 1 (2.3.7): regroup the coordinates of `(m.out × m.out → X)` by their first component.
  obtain ⟨eA⟩ := nonempty_homeomorph_pi_pi_of_partition (fun _ : m.out × m.out => X) St hdisj hcover
  -- Step 2: each block `St t` has cardinality `m`, so each block power is homeomorphic to `X^m`.
  have hblock : ∀ t : m.out, Nonempty ((↥(St t) → X) ≃ₜ Power X m) := by
    intro t
    have hcard : Cardinal.mk ↥(St t) = m := by
      have e : ↥(St t) ≃ m.out :=
        { toFun := fun s => s.1.2
          invFun := fun b => ⟨(t, b), rfl⟩
          left_inv := fun s => by
            obtain ⟨⟨a, b⟩, ha⟩ := s
            have ha' : a = t := ha
            subst ha'
            rfl
          right_inv := fun b => rfl }
      exact (Cardinal.mk_congr e).trans (Cardinal.mk_out m)
    obtain ⟨h⟩ := power_homeomorph (X := X) (S := ↥(St t)) hcard
    exact ⟨h.symm⟩
  have hb : ∀ t : m.out, (↥(St t) → X) ≃ₜ Power X m := fun t => Classical.choice (hblock t)
  -- Step 3: transport the blocks through the outer index set `m.out`.
  obtain ⟨eB⟩ : Nonempty ((∀ t : m.out, ↥(St t) → X) ≃ₜ (∀ _ : m.out, Power X m)) :=
    ⟨Homeomorph.piCongrRight hb⟩
  -- Step 4: `X^{m × m}` is homeomorphic to `X^m` since the index set has cardinality `m`.
  obtain ⟨eC⟩ := power_homeomorph (X := X) (S := m.out × m.out) hprod
  -- Chain: `(X^m)^m ≅ X^{m × m} ≅ X^m`.
  exact homeomorphic_iff_nonempty.mpr ⟨eB.symm.trans (eA.symm.trans eC.symm)⟩

end Engelking
