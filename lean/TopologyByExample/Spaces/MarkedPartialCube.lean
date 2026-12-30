/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.CpExtraDensity

/-!
# Partial binary functions with private columns

A finite partial function determines a point. Extend it across an infinite
column specific to that point. The resulting countable partial functions are
incomparable and realise every finite condition. Their finite restrictions
give a regular open base, with countable cellularity inherited from the full
binary cube.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MarkedPartialCube

/-- A column has countably many positions. -/
abbrev Coord := Set ℝ × ℕ

/-- A coordinate together with a chosen value. -/
abbrev Bit := Coord × Bool

/-- The full binary functions meeting the finite requirements. -/
def cyl (s : Finset Bit) : Set (Coord → Bool) := {f | ∀ b ∈ s, f b.1 = b.2}

/-- Points are finite sets of compatible requirements. -/
def Space := {s : Finset Bit // (cyl s).Nonempty}

/-- There are enough columns to label the finite conditions. -/
theorem exists_marker : Nonempty (Finset Bit ↪ Set ℝ) := by
  have hi : ℵ₀ ≤ #(Set ℝ) := aleph0_le_mk _
  have hb : (2 : Cardinal.{0}) ≤ #(Set ℝ) := (show (2 : Cardinal.{0}) ≤ ℵ₀ by simp).trans hi
  change #(Finset Bit) ≤ #(Set ℝ)
  simp only [mk_finset_of_infinite, Bit, Coord, mk_prod, lift_id, mk_nat, mk_bool,
    Cardinal.mul_eq_left hi hi aleph0_ne_zero, Cardinal.mul_eq_left hi hb two_ne_zero, le_refl]

/-- Assign a different column to every finite condition. -/
def marker : Finset Bit ↪ Set ℝ := Classical.choice exists_marker

/-- Fix a total extension to specify the added bits. -/
def label (p : Space) : Coord → Bool := p.property.choose

/-- Extend the original condition on the entire marked column. -/
def code (p : Space) : Set Bit :=
  (p.val : Set Bit) ∪ range fun n : ℕ ↦ ((marker p.val, n), label p (marker p.val, n))

theorem agree (p : Space) {b : Bit} (hb : b ∈ code p) : label p b.1 = b.2 := by
  rcases hb with hb | ⟨n, rfl⟩
  · exact p.property.choose_spec b hb
  rfl

/-- A basic neighbourhood prescribes finitely many bits. -/
def box (s : Finset Bit) : Set Space := {p | (s : Set Bit) ⊆ code p}

theorem mem_box (p : Space) : p ∈ box p.val := subset_union_left

instance : TopologicalSpace Space where
  IsOpen U := ∀ p ∈ U, ∃ s, p ∈ box s ∧ box s ⊆ U
  isOpen_univ p _ := ⟨_, mem_box p, subset_univ _⟩
  isOpen_inter _ _ hu hv p hp := by
    classical
    obtain ⟨s, hs, hu⟩ := hu p hp.1
    obtain ⟨t, ht, hv⟩ := hv p hp.2
    refine ⟨s ∪ t, ?_, fun q h ↦ ?_⟩
    · change (↑(s ∪ t) : Set Bit) ⊆ code p
      rw [Finset.coe_union]
      exact union_subset hs ht
    exact ⟨hu (fun b hb ↦ h (Finset.mem_union.mpr (.inl hb))),
      hv (fun b hb ↦ h (Finset.mem_union.mpr (.inr hb)))⟩
  isOpen_sUnion _ ho p hp := by
    obtain ⟨U, hu, h⟩ := mem_sUnion.mp hp
    obtain ⟨s, hs, ht⟩ := ho U hu p h
    exact ⟨s, hs, ht.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_box (s : Finset Bit) : IsOpen (box s) :=
  fun _ h ↦ ⟨s, h, Subset.rfl⟩

instance : T1Space Space := by
  classical
  refine t1Space_iff_exists_open.mpr fun p q hpq ↦ ?_
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset (q.val.image fun b ↦ b.1.2)
  let b : Bit := ((marker p.val, n), label p (marker p.val, n))
  have hp : b ∈ code p := Or.inr ⟨n, rfl⟩
  have hq : b ∉ code q := by
    rintro (h | ⟨m, hm⟩)
    · exact hn (Finset.mem_image.mpr ⟨b, h, rfl⟩)
    exact hpq (Subtype.ext (marker.injective (congrArg (fun a : Bit ↦ a.1.1) hm.symm)))
  refine ⟨box {b}, isOpen_box _, ?_, fun h ↦ hq (h (Finset.mem_singleton_self b))⟩
  exact fun z hz ↦ (Finset.mem_singleton.mp hz).symm ▸ hp

theorem nhds_basis (p : Space) :
    (𝓝 p).HasBasis (fun s : Finset Bit ↦ p ∈ box s) box := by
  refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
  · obtain ⟨V, hv, ho, hp⟩ := mem_nhds_iff.mp hu
    obtain ⟨s, hs, h⟩ := ho p hp
    exact ⟨s, hs, h.trans hv⟩
  rintro ⟨s, hs, h⟩
  exact mem_of_superset ((isOpen_box s).mem_nhds hs) h

instance : FirstCountableTopology Space where
  nhds_generated_countable p := by
    classical
    refine HasCountableBasis.isCountablyGenerated ⟨nhds_basis p, ?_⟩
    have : Countable (code p) :=
      (p.val.countable_toSet.union (countable_range _)).to_subtype
    refine (countable_range (fun s : Finset (code p) ↦ s.image Subtype.val)).mono ?_
    intro s hs
    let e : s → code p := fun b ↦ ⟨b.val, hs b.property⟩
    refine ⟨s.attach.image e, ?_⟩
    dsimp only
    rw [Finset.image_image]
    exact Finset.attach_image_val

private theorem realise {s : Finset Bit} {f : Coord → Bool} (hf : f ∈ cyl s) :
    (box s).Nonempty := ⟨⟨s, f, hf⟩, subset_union_left⟩

private theorem conflict {s : Finset Bit} {b : Bit} (hb : b ∈ s)
    {p : Space} (hp : b ∉ code p) {t : Finset Bit} (ht : p ∈ box t) :
    (box t \ closure (box s)).Nonempty := by
  classical
  let a : Bit := (b.1, !b.2)
  let u := insert a t
  have hne : (box u).Nonempty := by
    refine realise (f := Function.update (label p) b.1 (!b.2)) ?_
    intro c hc
    rcases Finset.mem_insert.mp hc with rfl | hc
    · simp [a]
    by_cases he : c.1 = b.1
    · have hcb : c.2 ≠ b.2 := fun he' ↦ hp ((Prod.ext he he' : c = b) ▸ ht hc)
      rw [he, Function.update_self]
      revert hcb
      cases c.2 <;> cases b.2 <;> decide
    rw [Function.update_of_ne he, agree p (ht hc)]
  have hd : Disjoint (box u) (box s) := by
    refine disjoint_left.mpr fun q hq hqs ↦ ?_
    have ha : label q b.1 = !b.2 := agree q (b := a) (hq (Finset.mem_insert_self _ _))
    rw [agree q (b := b) (hqs hb)] at ha
    simp at ha
  obtain ⟨q, hq⟩ := hne
  exact ⟨q, fun c hc ↦ hq (Finset.mem_insert_of_mem hc),
    disjoint_left.mp (hd.closure_right (isOpen_box _)) hq⟩

theorem regular_box (s : Finset Bit) : IsRegularOpen (box s) := by
  rw [isRegularOpen_iff]
  refine Subset.antisymm (fun p hp ↦ ?_) (interior_maximal subset_closure (isOpen_box s))
  obtain ⟨t, ht, hs⟩ := (nhds_basis p).mem_iff.mp (mem_interior_iff_mem_nhds.mp hp)
  intro b hb
  by_contra hn
  obtain ⟨q, hq, hqs⟩ := conflict (s := s) hb hn ht
  exact hqs (hs hq)

instance : SemiregularSpace Space where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun p W hp hw ↦ ?_
    · exact (show interior (closure s) = s from hs) ▸ isOpen_interior
    obtain ⟨s, hs, h⟩ := hw p hp
    exact ⟨_, regular_box s, hs, h⟩

private theorem isOpen_cyl (s : Finset Bit) : IsOpen (cyl s) := by
  have he : cyl s = ⋂ b ∈ s, (fun f : Coord → Bool ↦ f b.1) ⁻¹' {b.2} := by
    ext f
    simp [cyl]
  rw [he]
  exact isOpen_biInter_finset fun b _ ↦ (isOpen_discrete _).preimage (continuous_apply _)

/-- A disjoint family gives disjoint open cylinders in the full binary cube. -/
theorem ccc : ∀ S : Set (Set Space), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  classical
  intro S hS hd
  have chooseBox (U : S) : ∃ s, (cyl s).Nonempty ∧ box s ⊆ U.val := by
    obtain ⟨ho, p, hp⟩ := hS _ U.property
    obtain ⟨s, hs, h⟩ := ho p hp
    exact ⟨s, ⟨label p, fun _ hb ↦ agree p (hs hb)⟩, h⟩
  choose t ht hs using chooseBox
  have sep {U V : S} (hne : U ≠ V) : Disjoint (cyl (t U)) (cyl (t V)) := by
    refine disjoint_left.mpr fun f hf hg ↦ ?_
    have he : f ∈ cyl (t U ∪ t V) := by
      intro b hb
      exact (Finset.mem_union.mp hb).elim (hf b) (hg b)
    obtain ⟨p, hp⟩ := realise he
    exact disjoint_left.mp (hd U.property V.property (fun h ↦ hne (Subtype.ext h)))
      (hs U (fun _ h ↦ hp (Finset.mem_union.mpr (.inl h))))
      (hs V (fun _ h ↦ hp (Finset.mem_union.mpr (.inr h))))
  let g : S → Set (Coord → Bool) := fun U ↦ cyl (t U)
  have hinj : Function.Injective g := by
    intro U V he
    by_contra hn
    obtain ⟨f, hf⟩ := ht U
    exact disjoint_left.mp (sep hn) hf (show f ∈ g V from he ▸ (show f ∈ g U from hf))
  have hc : (range g).Countable := by
    apply ccc_pi_of_separable (Y := fun _ : Coord ↦ Bool)
    · rintro _ ⟨U, rfl⟩
      exact ⟨isOpen_cyl _, ht U⟩
    rintro _ ⟨U, rfl⟩ _ ⟨V, rfl⟩ hn
    exact sep (fun h ↦ hn (congrArg g h))
  have : Countable (range g) := hc.to_subtype
  exact countable_coe_iff.mp (Function.Injective.countable
    (show Function.Injective (rangeFactorization g) from
      fun _ _ h ↦ hinj (congrArg Subtype.val h)))

/-- Single requirements already exhibit more than continuum many points. -/
theorem not_small : ¬ #Space ≤ 𝔠 := by
  intro h
  let e : Set ℝ → Space := fun A ↦ ⟨{((A, 0), false)}, fun _ ↦ false, by simp [cyl]⟩
  have hi : Function.Injective e := by
    intro A B he
    have h := congrArg (fun p : Space ↦ p.val) he
    simpa [e] using h
  have hc := (mk_le_of_injective hi).trans h
  rw [mk_set, mk_real] at hc
  exact (Cardinal.cantor _).not_ge hc


/-- Every dense family must see every column. Each marked condition sees only
countably many of them. -/
theorem large_density : ¬ Cardinals.density Space ≤ 𝔠 := by
  intro h
  obtain ⟨D, hd, hc⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp h
  have labels (p : D) : ∃ g : ℕ → Bit, range g = code p.val := by
    have hn : (code p.val).Nonempty := ⟨_, Or.inr ⟨0, rfl⟩⟩
    have hcount : (code p.val).Countable :=
      p.val.val.countable_toSet.union (countable_range _)
    obtain ⟨f, he⟩ := hcount.exists_eq_range hn
    exact ⟨f, he.symm⟩
  choose f hf using labels
  let g : D × ℕ → Set ℝ := fun q ↦ (f q.1 q.2).1.1
  have hsurj : Function.Surjective g := by
    intro A
    let b : Bit := ((A, 0), false)
    have he : (box {b}).Nonempty := realise (f := fun _ ↦ false) (by simp [cyl, b])
    obtain ⟨p, hp, hpD⟩ := dense_iff_inter_open.mp hd _ (isOpen_box _) he
    have hb : b ∈ range (f ⟨p, hpD⟩) := by
      rw [hf]
      exact hp (Finset.mem_singleton_self _)
    obtain ⟨n, hn⟩ := hb
    exact ⟨(⟨p, hpD⟩, n), congrArg (fun z : Bit ↦ z.1.1) hn⟩
  have hle := mk_le_of_surjective hsurj
  simp only [mk_prod, lift_id, mk_nat, mk_set, mk_real] at hle
  exact (Cardinal.cantor _).not_ge (hle.trans ((mul_le_mul' hc aleph0_le_continuum).trans_eq
    (Cardinal.mul_eq_self aleph0_le_continuum)))

instance : Nontrivial Space := by
  by_contra hn
  have : Subsingleton Space := not_nontrivial_iff_subsingleton.mp hn
  exact not_small ((mk_le_aleph0_iff.mpr inferInstance).trans aleph0_le_continuum)

end TopologyByExample.MarkedPartialCube
