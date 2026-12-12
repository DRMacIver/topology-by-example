/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5OrderedCuts
public import TopologyByExample.Wip.Conj5SeparatorFamily

/-!
# A simultaneous restriction on countable separators in a Polish biconnected space

Choose countably many families of possible remainders in advance. There is a single
cut for which each applicable family has the following property. Given compact
sets on opposite sides, two ordered cuts separating these compact sets have only
finitely many common exceptional points. Both remainders are supported on a
closed countable union of members of the family.

One may in particular prescribe subsets of the space in which the separators
are to lie. The conclusion holds simultaneously for each prescribed subset
containing the chosen remainder. No dispersion point is assumed or excluded.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5OrderedCuts

variable {X : Type*} [TopologicalSpace X]

private def patch {b : Set (Set X)} (s : Finset b) : Set X := ⋃ i ∈ s, (i : Set X)

private theorem approx_of_basis {b : Set (Set X)} [Countable b] (hb : IsTopologicalBasis b)
    {P K : Set X} (hp : IsOpen P) (hk : IsCompact K) (hkp : K ⊆ P) :
    ∃ s : ℕ → Finset b, Approx (fun n ↦ patch (s n)) P ∧ K ⊆ patch (s 0) := by
  classical
  obtain ⟨e, he⟩ := Countable.exists_injective_nat b
  let T (n : ℕ) := {i : b | e i < n ∧ (i : Set X) ⊆ P}
  have hfin (n : ℕ) : (T n).Finite :=
    ((finite_Iio n).preimage he.injOn).subset fun _ h ↦ h.1
  let F (n : ℕ) := (hfin n).toFinset
  have hmem (x : X) (n : ℕ) :
      x ∈ patch (F n) ↔ ∃ i : b, (e i < n ∧ (i : Set X) ⊆ P) ∧ x ∈ (i : Set X) := by
    simp only [patch, F, mem_iUnion, Finite.mem_toFinset, T, mem_ofPred_eq, exists_prop]
  have ho (n : ℕ) : IsOpen (patch (F n)) :=
    isOpen_biUnion fun i _ ↦ hb.isOpen i.property
  have hm : Monotone (fun n ↦ patch (F n)) := by
    intro n m h x hx
    obtain ⟨i, ⟨hi, hs⟩, hxi⟩ := (hmem x n).mp hx
    exact (hmem x m).mpr ⟨i, ⟨hi.trans_le h, hs⟩, hxi⟩
  have hcov : P ⊆ ⋃ n, patch (F n) := by
    intro x hx
    obtain ⟨U, hu, hxu, hup⟩ := hb.exists_subset_of_mem_open hx hp
    exact mem_iUnion.mpr ⟨e ⟨U, hu⟩ + 1, (hmem x _).mpr
      ⟨⟨U, hu⟩, ⟨Nat.lt_succ_self _, hup⟩, hxu⟩⟩
  obtain ⟨m, hkm⟩ := hk.elim_directed_cover _ ho (hkp.trans hcov) hm.directed_le
  refine ⟨fun n ↦ F (m + n), ⟨fun n ↦ ho _, fun _ _ h ↦ hm (Nat.add_le_add_left h m),
    Subset.antisymm ?_ ?_⟩, hkm⟩
  · intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    obtain ⟨i, ⟨_, hi⟩, hxi⟩ := (hmem x _).mp hn
    exact hi hxi
  · intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov hx)
    exact mem_iUnion.mpr ⟨n, hm (Nat.le_add_left n m) hn⟩

/-- Two ordered cuts on opposite sides of a given cut. Their remainders overlap
only finitely and are supported by one closed countable union of allowed sets. -/
def HasOrderedCuts (𝒜 : Set (Set X)) (P Q : Set X) : Prop :=
  ∀ K L : Set X, IsCompact K → K ⊆ P → IsCompact L → L ⊆ Q →
    ∃ U V W Z : Set X, Cut U V ∧ Cut W Z ∧
      K ⊆ U ∧ U ⊆ P ∧ Q ⊆ V ∧ L ⊆ Z ∧ Z ⊆ Q ∧ P ⊆ W ∧
      ((U ∪ V)ᶜ ∩ (W ∪ Z)ᶜ).Finite ∧
      ∃ T : Set X, IsClosed T ∧ T.Countable ∧ (U ∪ V)ᶜ ∪ (W ∪ Z)ᶜ ⊆ T ∧
        ∀ x ∈ T, ∃ S ∈ 𝒜, x ∈ S ∧ S ⊆ T

/-- A single countable separator and all separators contained in it work for every
applicable family in a prescribed countable list. -/
theorem exists_simultaneous [PolishSpace X] [Nontrivial X] [BiconnectedSpace X]
    {ι : Type*} [Countable ι] (𝒜 : ι → Set (Set X)) :
    ∃ S : Set X, ClosedSeparator S ∧ S.Countable ∧
      ∀ i, ∀ P Q : Set X, Cut P Q → (P ∪ Q)ᶜ ⊆ S → (P ∪ Q)ᶜ ∈ 𝒜 i →
       HasOrderedCuts (𝒜 i) P Q := by
  obtain ⟨b, hc, _, hb⟩ := exists_countable_basis X
  let := hc.to_subtype
  let J (p : ι × Finset b × Finset b) := forced (𝒜 p.1) (patch p.2.1) (patch p.2.2)
  let 𝓕 : Set (Set X) := {F ∈ range J | F.Infinite}
  obtain ⟨S, hs, hsc, he⟩ := Conj5SeparatorFamily.escapes
    (show 𝓕.Countable from (countable_range J).mono (fun _ h ↦ h.1)) (fun _ h ↦ h.2)
  refine ⟨S, hs, hsc, ?_⟩
  intro i P Q hpq hsub hi K L hk hkp hl hlq
  obtain ⟨s, hu, hks⟩ := approx_of_basis hb hpq.left hk hkp
  obtain ⟨t, hv, hlt⟩ := approx_of_basis hb hpq.right hl hlq
  have hf (n : ℕ) : (forced (𝒜 i) (patch (s n)) (patch (t n))).Finite := by
    by_contra h
    apply he _ ⟨⟨(i, s n, t n), rfl⟩, h⟩
    exact fun x hx ↦ hsub (hx P Q hpq hi ((subset_iUnion _ n).trans hu.exh.subset)
      ((subset_iUnion _ n).trans hv.exh.subset))
  obtain ⟨U, V, W, Z, huv, hwz, hus, hup, hqv, hzt, hzq, hpw, hfin, ht⟩ :=
    ordered_cuts hpq hi hu hv hf
  exact ⟨U, V, W, Z, huv, hwz, hks.trans hus, hup, hqv, hlt.trans hzt, hzq, hpw,
    hfin.symm ▸ hf 0, ht⟩

end TopologyByExample.Conj5OrderedCuts
