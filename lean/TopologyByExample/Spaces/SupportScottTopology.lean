/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SupportScottCodes
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Bases

/-!
# The topology of finite support observations

Every neighbourhood of a point contains all points whose supports fit into a specified
finite approximation of its support. A sequence of atoms converges to every point. Its
decreasing tails witness the failure of well-filteredness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.SupportScott

open TopologyByExample.SupportScott.Tree Set Filter Topology TopologicalSpace

instance : TopologicalSpace Point where
  IsOpen U := ∀ p ∈ U, ∃ n, ∀ y : Point, Below n y.val p.val → y ∈ U
  isOpen_univ _ _ := ⟨0, fun _ _ ↦ trivial⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨m, hm⟩ := hU x hx.1
    obtain ⟨n, hn⟩ := hV x hx.2
    exact ⟨max m n, fun y hy ↦
      ⟨hm y (below_mono (le_max_left _ _) hy), hn y (below_mono (le_max_right _ _) hy)⟩⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hU, hxU⟩ := hx
    obtain ⟨n, hn⟩ := hS U hU x hxU
    exact ⟨n, fun y hy ↦ mem_sUnion_of_mem (hn y hy) hU⟩

/-- Neighbourhood criterion in terms of finite support observations. -/
theorem isOpen_iff (U : Set Point) :
    IsOpen U ↔ ∀ p ∈ U, ∃ n, ∀ y : Point, Below n y.val p.val → y ∈ U := Iff.rfl

private theorem isOpen_box (n : ℕ) (s : Set (Sig n)) :
    IsOpen {x : Point | code n '' supp x.val ⊆ s} :=
  (isOpen_iff _).2 fun _ hx ↦ ⟨n, fun _ hy ↦ Set.Subset.trans hy hx⟩

private theorem isOpen_below (n : ℕ) (p : Tree) :
    IsOpen {x : Point | Below n x.val p} :=
  isOpen_box n (code n '' supp p)

/-- The specialisation order is exactly support membership. -/
theorem spec_iff {x y : Point} : y ⤳ x ↔ y.val ∈ supp x.val := by
  rw [specializes_iff_forall_open]
  constructor
  · intro h
    have hcode (n : ℕ) : Below n y.val x.val :=
      h _ (isOpen_below n x.val) (Set.Subset.refl _)
    obtain ⟨r, hr, he⟩ := tight x.property.1 (pure y.val) fun n ↦
      Ultrafilter.mem_pure.2 (hcode n (mem_image_of_mem _ (mem_supp y.val)))
    have hEq : y.val = r := code_ext fun n ↦ Ultrafilter.mem_pure.1 (he n)
    exact hEq.symm ▸ hr
  · intro h U hU hx
    obtain ⟨n, hn⟩ := (isOpen_iff U).1 hU x hx
    exact hn y (image_mono (supp_sub h))

instance : T0Space Point where
  t0 _ _ h := by
    obtain ⟨h₁, h₂⟩ := inseparable_iff_specializes_and.1 h
    exact Subtype.ext (supp_antisymm (spec_iff.1 h₂) (spec_iff.1 h₁))

instance : SecondCountableTopology Point := by
  let B : (Σ n, Set (Sig n)) → Set Point := fun i ↦ {x | code i.1 '' supp x.val ⊆ i.2}
  refine IsTopologicalBasis.secondCountableTopology ?_ (countable_range B)
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨i, rfl⟩
    exact isOpen_box i.1 i.2
  · intro x U hx hU
    obtain ⟨n, hn⟩ := (isOpen_iff U).1 hU x hx
    exact ⟨_, mem_range_self (f := B) ⟨n, code n '' supp x.val⟩,
      Set.Subset.refl _, fun y hy ↦ hn y hy⟩

private theorem tendsto_of_codes {ι : Type} {f : ι → Point} {l : Filter ι}
    {r : Tree} {x : Point} (hr : r ∈ supp x.val)
    (h : ∀ n, ∀ᶠ i in l, code n (f i).val = code n r) :
    Tendsto f l (𝓝 x) := by
  refine tendsto_nhds.2 fun U hU hx ↦ ?_
  obtain ⟨n, hn⟩ := (isOpen_iff U).1 hU x hx
  exact (h (n + 1)).mono fun i hi ↦
    hn (f i) (Set.Subset.trans (below_of_eq hi) (image_mono (supp_sub hr)))

private theorem exists_code_limit {F : Ultrafilter Point} {x : Point}
    (h : (F : Filter Point) ≤ 𝓝 x) :
    ∃ r ∈ supp x.val, ∀ n, ∀ᶠ y in (F : Filter Point), code n y.val = code n r := by
  refine tight x.property.1 (F.map Subtype.val) fun n ↦ ?_
  apply Ultrafilter.mem_map.2
  have hx : {y : Point | Below n y.val x.val} ∈ (F : Filter Point) :=
    h ((isOpen_below n x.val).mem_nhds (Set.Subset.refl _))
  exact mem_of_superset hx fun y hy ↦ hy (mem_image_of_mem _ (mem_supp y.val))

instance : CoherentSpace Point where
  isCompact_inter K H hK sK hH sH := by
    refine isCompact_iff_ultrafilter_le_nhds'.2 fun F hF ↦ ?_
    obtain ⟨x, hx, hxF⟩ := hK.ultrafilter_le_nhds' F (mem_of_superset hF inter_subset_left)
    obtain ⟨y, hy, hyF⟩ := hH.ultrafilter_le_nhds' F (mem_of_superset hF inter_subset_right)
    obtain ⟨r, hr, hFr⟩ := exists_code_limit hxF
    obtain ⟨s, hs, hFs⟩ := exists_code_limit hyF
    have hrs : r = s := by
      refine code_ext fun n ↦ ?_
      obtain ⟨_, h₁, h₂⟩ := ((hFr n).and (hFs n)).exists
      exact h₁.symm.trans h₂
    subst s
    suffices ∃ z ∈ K ∩ H, r ∈ supp z.val by
      obtain ⟨z, hz, hrz⟩ := this
      exact ⟨z, hz, tendsto_id'.mp (tendsto_of_codes (f := id) hrz hFr)⟩
    by_cases hz : r = atom 0
    · obtain ⟨z, h⟩ := Ultrafilter.nonempty_of_mem hF
      exact ⟨z, h, hz.symm ▸ zero_mem z.val⟩
    · let z : Point := ⟨r, good_mem x.property.1 hr, hz⟩
      exact ⟨z, ⟨isSaturated_iff_forall_specLE.1 sK x hx z
        (specLE_iff_specializes.2 (spec_iff.2 hr)),
        isSaturated_iff_forall_specLE.1 sH y hy z (specLE_iff_specializes.2 (spec_iff.2 hs))⟩,
        mem_supp _⟩

private def q (n : ℕ) : Point := ⟨atom (n + 1), trivial, by simp⟩

instance : Nontrivial Point := ⟨q 0, q 1, fun h => by
  have e := congrArg Subtype.val h
  simp only [q, Tree.atom.injEq] at e
  omega⟩

private theorem q_limit (x : Point) : Tendsto q atTop (𝓝 x) :=
  tendsto_of_codes (zero_mem _) atom_limit

private def tail (m : ℕ) := range fun j ↦ q (j + m)

private theorem q_mem (m : ℕ) : q m ∈ tail m :=
  ⟨0, congrArg q (Nat.zero_add m)⟩

private theorem tail_anti : Antitone tail := by
  rintro m n h _ ⟨j, rfl⟩
  exact ⟨j + n - m, congrArg q (by omega)⟩

private theorem tail_compact (m : ℕ) : IsCompact (tail m) := by
  have h : Tendsto (fun j ↦ q (j + m)) atTop (𝓝 (q m)) :=
    (q_limit (q m)).comp (tendsto_add_atTop_nat m)
  rw [← insert_eq_of_mem (q_mem m)]
  exact h.isCompact_insert_range

private theorem tail_saturated (m : ℕ) : IsSaturated (tail m) := by
  refine isSaturated_iff_forall_specLE.2 ?_
  rintro _ ⟨j, rfl⟩ y hy
  have h : y.val ∈ supp (atom (j + m + 1)) := spec_iff.1 (specLE_iff_specializes.1 hy)
  simp only [supp, mem_insert_iff, mem_singleton_iff] at h
  exact ⟨j, Subtype.ext (h.resolve_left y.property.2).symm⟩

/-- Tails of the atoms form a descending sequence of nonempty compact saturated
sets with empty intersection. -/
theorem not_wellFiltered : ¬ WellFilteredSpace Point := by
  intro h
  have hd : DirectedOn (· ⊇ ·) (range tail) := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨_, mem_range_self (max m n), tail_anti (le_max_left _ _), tail_anti (le_max_right _ _)⟩
  have he : ⋂₀ range tail ⊆ ∅ := by
    intro x hx
    obtain ⟨j, hj⟩ := hx (tail 0) (mem_range_self 0)
    obtain ⟨k, hk⟩ := hx (tail (j + 1)) (mem_range_self (j + 1))
    have hne := congrArg Subtype.val (hj.trans hk.symm)
    simp only [q, Tree.atom.injEq] at hne
    omega
  obtain ⟨_, ⟨m, rfl⟩, hsub⟩ := h.exists_subset_of_sInter_subset _ (range_nonempty _) hd
    (by rintro _ ⟨n, rfl⟩; exact ⟨tail_compact n, tail_saturated n⟩) ∅ isOpen_empty he
  exact hsub (q_mem m)

/-- The finite approximations of the missing zero label give dense open sets with
empty intersection. -/
theorem not_baire : ¬ BaireSpace Point := by
  intro h
  let U (n : ℕ) : Set Point := {x | Below n x.val (atom 0)}
  have hd (n : ℕ) : Dense (U n) := by
    refine dense_iff_inter_open.2 ?_
    rintro V hV ⟨x, hx⟩
    have hv : ∀ᶠ j in atTop, q j ∈ V := q_limit x (hV.mem_nhds hx)
    obtain ⟨j, hj, he⟩ := (hv.and (atom_limit (n + 1))).exists
    exact ⟨q j, hj, below_of_eq he⟩
  have hd' := dense_iInter_of_isOpen_nat (f := U) (fun n ↦ isOpen_below n _) hd
  obtain ⟨x, _, hx⟩ := dense_iff_inter_open.1 hd' univ isOpen_univ ⟨q 0, trivial⟩
  refine x.property.2 (code_ext fun n ↦ ?_)
  have hn : Below n x.val (atom 0) := mem_iInter.1 hx n
  have he := hn (mem_image_of_mem _ (mem_supp x.val))
  simpa only [supp, insert_eq_of_mem (mem_singleton (atom 0)), image_singleton,
    mem_singleton_iff] using he

end TopologyByExample.SupportScott
