import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_15

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.17, reduced form. The index set has cardinality at most `2 ^ m`; the finite
supports of the basic boxes give a subset `S0` of cardinality at most `2 ^ m`, and the density
theorem 2.3.15 yields a dense set `A` of size at most `m` in the product over `S0`. Each member of
the family contains a point of `A`, and disjointness makes these points distinct. -/
private theorem card_le_of_pairwise_disjoint_open_of_card_le_two_pow
    {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)] {m : Cardinal.{u}}
    (hm : Cardinal.aleph0 ≤ m) (hd : ∀ s, density (X s) ≤ m)
    {ι : Type u} (U : ι → Set (∀ s, X s))
    (hU_open : ∀ t, IsOpen (U t)) (hU_nonempty : ∀ t, (U t).Nonempty)
    (hU_disj : Pairwise fun t t' => Disjoint (U t) (U t'))
    (hι : Cardinal.mk ι ≤ (2 : Cardinal.{u}) ^ m) :
    Cardinal.mk ι ≤ m := by
  classical
  choose x hx using hU_nonempty
  choose I u hIu hsub using fun t => (isOpen_pi_iff.mp (hU_open t)) (x t) (hx t)
  set S0 : Set S := ⋃ t, ((I t : Finset S) : Set S) with hS0def
  have h3 : Cardinal.aleph0 ≤ (2 : Cardinal.{u}) ^ m := hm.trans (Cardinal.cantor m).le
  have hS0card : Cardinal.mk S0 ≤ (2 : Cardinal.{u}) ^ m := by
    have h1 : Cardinal.mk S0 ≤ Cardinal.mk ι * ⨆ t, Cardinal.mk ((I t : Finset S) : Set S) :=
      Cardinal.mk_iUnion_le _
    have h2 : (⨆ t, Cardinal.mk ((I t : Finset S) : Set S)) ≤ Cardinal.aleph0 :=
      ciSup_le' fun t => Cardinal.mk_le_aleph0_iff.2 (I t).countable_toSet
    calc Cardinal.mk S0 ≤ Cardinal.mk ι * Cardinal.aleph0 := h1.trans (mul_le_mul' le_rfl h2)
      _ ≤ (2 : Cardinal.{u}) ^ m * (2 : Cardinal.{u}) ^ m := mul_le_mul' hι h3
      _ = (2 : Cardinal.{u}) ^ m := Cardinal.mul_eq_self h3
  -- Theorem 2.3.15 applied to the product over the finite-support index set `S0`.
  obtain ⟨A, hA, hAcard⟩ := density_le_iff.mp
    (density_pi_le_of_density_le (S := S0) (X := fun s : S0 => X s.1) m hm
      (fun s => hd s.1) hS0card)
  -- The box in the `S0`-product corresponding to `U t`.
  have hJfin : ∀ t, ({s : S0 | s.1 ∈ I t}).Finite := fun t =>
    (I t).finite_toSet.preimage Subtype.val_injective.injOn
  have hBopen : ∀ t, IsOpen (Set.pi {s : S0 | s.1 ∈ I t} (fun s => u t s.1)) := fun t =>
    isOpen_set_pi (hJfin t) (fun s hs => (hIu t s.1 hs).1)
  have hBne : ∀ t, (Set.pi {s : S0 | s.1 ∈ I t} (fun s => u t s.1)).Nonempty := fun t =>
    ⟨fun s => x t s.1, Set.mem_pi.2 fun s hs => (hIu t s.1 hs).2⟩
  choose a ha haB using fun t => hA.exists_mem_open (hBopen t) (hBne t)
  have hinj : Function.Injective (fun t => (⟨a t, ha t⟩ : A)) := by
    intro t t' htt
    have hat : a t = a t' := congrArg Subtype.val htt
    by_contra hne
    let z : ∀ s, X s := fun s => if h : s ∈ S0 then a t ⟨s, h⟩ else x t s
    have hzU : ∀ τ, a τ = a t → z ∈ U τ := by
      intro τ hτ
      refine hsub τ (Set.mem_pi.2 ?_)
      intro s hs
      have hsS0 : s ∈ S0 := Set.mem_iUnion.2 ⟨τ, hs⟩
      have hzs : z s = a t ⟨s, hsS0⟩ := by simp [z, hsS0]
      rw [hzs]
      have hb : a t ∈ Set.pi {s : S0 | s.1 ∈ I τ} (fun s => u τ s.1) := by
        rw [← hτ]
        exact haB τ
      exact Set.mem_pi.1 hb ⟨s, hsS0⟩ hs
    exact Set.disjoint_left.mp (hU_disj hne) (hzU t rfl) (hzU t' hat.symm)
  exact (Cardinal.mk_le_of_injective hinj).trans hAcard

/-- Engelking 2.3.17. Let `m` be an infinite cardinal such that every factor `X_s` of a Cartesian
product has density at most `m`. Then any family of pairwise disjoint non-empty open subsets of the
product has cardinality at most `m`. Here the family is indexed by `T`, and its cardinality is
`Cardinal.mk T`. -/
theorem pairwise_disjoint_open_card_le_of_density_le {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m)
    (hd : ∀ s, density (X s) ≤ m) {T : Type u} (U : T → Set (∀ s, X s))
    (hU_open : ∀ t, IsOpen (U t)) (hU_nonempty : ∀ t, (U t).Nonempty)
    (hU_disj : Pairwise fun t t' => Disjoint (U t) (U t')) :
    Cardinal.mk T ≤ m := by
  classical
  by_contra hlt
  have hlt' : m < Cardinal.mk T := not_le.mp hlt
  -- Without loss of generality the index set has size at most `2 ^ m`: pass to a subfamily of
  -- size `min |T| (2 ^ m)`, which still exceeds `m`.
  have hlt2 : m < min (Cardinal.mk T) ((2 : Cardinal.{u}) ^ m) :=
    lt_min hlt' (Cardinal.cantor m)
  obtain ⟨p, hp⟩ := Cardinal.le_mk_iff_exists_set.mp
    (min_le_left (Cardinal.mk T) ((2 : Cardinal.{u}) ^ m))
  have hι : Cardinal.mk p ≤ (2 : Cardinal.{u}) ^ m := by
    rw [hp]
    exact min_le_right _ _
  have hle := card_le_of_pairwise_disjoint_open_of_card_le_two_pow hm hd
    (fun t : p => U t.1) (fun t => hU_open t.1) (fun t => hU_nonempty t.1)
    (fun t t' htt => hU_disj (fun h => htt (Subtype.ext h))) hι
  rw [hp] at hle
  exact absurd hle (not_le.mpr hlt2)

end Engelking
