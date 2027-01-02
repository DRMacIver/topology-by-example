/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.QuasiForward
public import TopologyByExample.Theorems.GenericPoints
import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Data.Nat.Pairing

/-!
# Subsets of the real line ordered by end extension

The Scott space of this algebraic dcpo is compact, coherent and first
countable. A compatible quasi-metric would allow reverse distances to
be tested repeatedly along a bounded branch, with a final extension
witnessing a missed test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample.RealEndExtension

/-- A point is an arbitrary subset of the real line. -/
@[ext] structure Space where
  /-- The underlying set of reals. -/
  val : Set ℝ

instance : Nontrivial Space :=
  ⟨⟨⟨∅⟩, ⟨univ⟩, fun h ↦ empty_ne_univ (congrArg Space.val h)⟩⟩

/-- The cone obtained by prescribing the initial segment through `a`. -/
def cone (A : Space) (a : ℝ) : Set Space :=
  {B | ∀ t ≤ a, t ∈ A.val ↔ t ∈ B.val}

/-- Every element of the smaller set determines a common initial segment. -/
def Prefix (A B : Space) : Prop := ∀ a ∈ A.val, B ∈ cone A a

variable {A B C : Space} {a b : ℝ}

private theorem own (A : Space) (a : ℝ) : A ∈ cone A a := fun _ _ ↦ Iff.rfl

private theorem shrink (h : a ≤ b) : cone A b ⊆ cone A a :=
  fun _ hx t ht ↦ hx t (ht.trans h)

private theorem subset (h : Prefix A B) : A.val ⊆ B.val :=
  fun a ha ↦ (h a ha a le_rfl).mp ha

private theorem refl (A : Space) : Prefix A A := fun _ _ ↦ own _ _

private theorem trans (h : Prefix A B) (h' : Prefix B C) : Prefix A C :=
  fun a ha t ht ↦ (h a ha t ht).trans (h' a (subset h ha) t ht)

instance : TopologicalSpace Space where
  IsOpen U := ∀ A ∈ U, (∀ B, B ∈ U) ∨ ∃ a ∈ A.val, cone A a ⊆ U
  isOpen_univ _ _ := Or.inl mem_univ
  isOpen_inter U V hu hv A ha := by
    rcases hu A ha.1 with h | ⟨a, ha', h⟩ <;> rcases hv A ha.2 with k | ⟨b, hb, k⟩
    · exact Or.inl fun B ↦ ⟨h B, k B⟩
    · exact Or.inr ⟨b, hb, fun B hm ↦ ⟨h B, k hm⟩⟩
    · exact Or.inr ⟨a, ha', fun B hm ↦ ⟨h hm, k B⟩⟩
    · rcases le_total a b with hab | hba
      · exact Or.inr ⟨b, hb, fun _ hm ↦ ⟨h (shrink hab hm), k hm⟩⟩
      · exact Or.inr ⟨a, ha', fun _ hm ↦ ⟨h hm, k (shrink hba hm)⟩⟩
  isOpen_sUnion S hs A ha := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp ha
    rcases hs U hu A hx with h | ⟨a, ha', h⟩
    · exact Or.inl fun B ↦ subset_sUnion_of_mem hu (h B)
    · exact Or.inr ⟨a, ha', h.trans (subset_sUnion_of_mem hu)⟩

private theorem open_cone (ha : a ∈ A.val) : IsOpen (cone A a) := by
  intro B hb
  exact Or.inr ⟨a, (hb a le_rfl).mp ha, fun C hc t ht ↦ (hb t ht).trans (hc t ht)⟩

private theorem basic {U : Set Space} (hu : U ∈ 𝓝 A) :
    (∀ B, B ∈ U) ∨ ∃ a ∈ A.val, cone A a ⊆ U := by
  obtain ⟨V, hs, hv, ha⟩ := mem_nhds_iff.mp hu
  rcases hv A ha with h | ⟨a, ha', h⟩
  · exact Or.inl fun B ↦ hs (h B)
  · exact Or.inr ⟨a, ha', h.trans hs⟩

/-- Specialisation is precisely end extension. -/
theorem spec : SpecLE A B ↔ Prefix A B := by
  rw [specLE_iff_forall_isOpen]
  refine ⟨fun h a ha ↦ h (cone A a) (open_cone ha) (own A a), fun h U hu ha ↦ ?_⟩
  rcases hu A ha with hall | ⟨a, hx, hs⟩
  · exact hall B
  · exact hs (h a hx)

/-- Antisymmetry follows already from inclusion. -/
theorem t0Space : T0Space Space := by
  refine (t0Space_iff_inseparable _).mpr fun A B h ↦ Space.ext ?_
  exact subset_antisymm
    (subset (spec.mp (specLE_iff_specializes.mpr h.symm.specializes)))
    (subset (spec.mp (specLE_iff_specializes.mpr h.specializes)))

/-- The empty set is an initial segment of every set. -/
theorem focal : HasFocalPoint Space :=
  ⟨⟨∅⟩, fun _ ↦ specLE_iff_specializes.mp (spec.mpr fun _ h ↦ False.elim h)⟩

/-- The only neighbourhood of the empty set already covers the space. -/
theorem compactSpace : CompactSpace Space := by
  have := focal
  exact HasFocalPoint.compact

/-- Two distinct singletons have no common end extension. -/
theorem not_generic : ¬HasGenericPoint Space := by
  rintro ⟨A, h⟩
  have h₀ : Prefix ⟨{0}⟩ A := spec.mp (specLE_iff_specializes.mpr (h _))
  have h₁ : Prefix ⟨{1}⟩ A := spec.mp (specLE_iff_specializes.mpr (h _))
  exact zero_ne_one ((h₁ 1 (mem_singleton _) 0 zero_le_one).mpr (subset h₀ (mem_singleton _)))

/-- The principal open sets of the empty set and of the segments
ending at their greatest element form a base. -/
theorem bSpace : BSpace Space where
  exists_open_saturation U hu A ha := by
    rcases hu A ha with hall | ⟨a, hx, hs⟩
    · let Z : Space := ⟨∅⟩
      have he : saturation {Z} = univ := by
        rw [saturation_singleton_eq]
        exact eq_univ_of_forall fun _ ↦ spec.mpr fun _ h ↦ False.elim h
      exact ⟨Z, hall Z, he.symm ▸ isOpen_univ, he.symm ▸ mem_univ A⟩
    · let P : Space := ⟨A.val ∩ Iic a⟩
      have hp : P ∈ cone A a := fun _ ht ↦ ⟨fun h ↦ ⟨h, ht⟩, And.left⟩
      have he : saturation {P} = cone A a := by
        rw [saturation_singleton_eq]
        ext B
        refine spec.trans ⟨fun h t ht ↦ (hp t ht).trans (h a ⟨hx, le_rfl⟩ t ht), ?_⟩
        exact fun h _ hb t ht ↦ (hp t (ht.trans hb.2)).symm.trans (h t (ht.trans hb.2))
      exact ⟨P, hs hp, he.symm ▸ open_cone hx, he.symm ▸ own A a⟩

private def join (D : Set Space) : Space := ⟨{a | ∃ A ∈ D, a ∈ A.val}⟩

private theorem join_spec {D : Set Space} (hne : D.Nonempty) (hd : DirectedOn SpecLE D) :
    IsSpecLUB D (join D) ∧ join D ∈ closure D := by
  have hp (A) (ha : A ∈ D) : Prefix A (join D) := by
    intro a hx t ht
    refine ⟨fun h ↦ ⟨A, ha, h⟩, ?_⟩
    rintro ⟨B, hb, h⟩
    obtain ⟨C, _, hac, hbc⟩ := hd _ ha _ hb
    exact (spec.mp hac a hx t ht).mpr (subset (spec.mp hbc) h)
  refine ⟨⟨fun A ha ↦ spec.mpr (hp A ha), fun B hb ↦ spec.mpr ?_⟩, ?_⟩
  · rintro a ⟨A, ha, hx⟩ t ht
    exact (hp A ha a hx t ht).symm.trans (spec.mp (hb A ha) a hx t ht)
  · refine mem_closure_iff.mpr fun U hu hx ↦ ?_
    rcases hu _ hx with hall | ⟨a, ⟨A, ha, hy⟩, hs⟩
    · exact ⟨hne.some, hall _, hne.some_mem⟩
    · exact ⟨A, hs (fun t ht ↦ (hp A ha a hy t ht).symm), ha⟩

/-- Nonempty directed suprema are unions, and lie in the closure of the family. -/
theorem dSpace : DSpace Space := ⟨t0Space, fun D hne hd ↦ ⟨join D, join_spec hne hd⟩⟩

/-- This is the Scott topology of the end-extension order. -/
theorem scott : ScottTopologySpace Space := by
  have := dSpace
  have := bSpace
  have := cSpace_of_bSpace (X := Space)
  exact scottTopologySpace_of_cSpace_of_dSpace

private theorem comparable {f : Ultrafilter Space} (ha : (f : Filter Space) ≤ 𝓝 A)
    (hb : (f : Filter Space) ≤ 𝓝 B) : SpecLE A B ∨ SpecLE B A := by
  rw [spec, spec]
  by_contra! h
  obtain ⟨h₁, h₂⟩ := h
  unfold Prefix at h₁ h₂
  push Not at h₁ h₂
  obtain ⟨a, ha', h₁⟩ := h₁
  obtain ⟨b, hb', h₂⟩ := h₂
  obtain ⟨C, hc, hd⟩ := Filter.nonempty_of_mem (inter_mem
    (ha ((open_cone ha').mem_nhds (own A a))) (hb ((open_cone hb').mem_nhds (own B b))))
  rcases le_total a b with hab | hba
  · exact h₁ fun t ht ↦ (hc t ht).trans (hd t (ht.trans hab)).symm
  · exact h₂ fun t ht ↦ (hd t ht).trans (hc t (ht.trans hba)).symm

/-- Two limits of one ultrafilter are comparable, so the larger limit
lies in both compact saturated sets. -/
theorem coherent : CoherentSpace Space := by
  refine ⟨fun K L hk sk hl sl ↦ isCompact_iff_ultrafilter_le_nhds.mpr fun f hf ↦ ?_⟩
  obtain ⟨A, ha, hfa⟩ := hk.ultrafilter_le_nhds f (hf.trans (principal_mono.mpr inter_subset_left))
  obtain ⟨B, hb, hfb⟩ := hl.ultrafilter_le_nhds f (hf.trans (principal_mono.mpr inter_subset_right))
  rcases comparable hfa hfb with h | h
  · exact ⟨B, ⟨isSaturated_iff_forall_specLE.mp sk A ha B h, hb⟩, hfb⟩
  · exact ⟨A, ⟨ha, isSaturated_iff_forall_specLE.mp sl B hb A h⟩, hfa⟩

private theorem cofinal (S : Set ℝ) : ∃ D ⊆ S, D.Countable ∧ ∀ a ∈ S, ∃ b ∈ D, a ≤ b := by
  by_cases h : ∃ b ∈ S, ∀ a ∈ S, a ≤ b
  · obtain ⟨b, hb, h⟩ := h
    exact ⟨{b}, singleton_subset_iff.mpr hb, countable_singleton b,
      fun a ha ↦ ⟨b, mem_singleton _, h a ha⟩⟩
  push Not at h
  have hl : IsLindelof S := by
    simpa using isLindelof_range (continuous_subtypeVal (p := fun x ↦ x ∈ S))
  obtain ⟨D, hd, hc, hs⟩ := hl.elim_countable_subcover_image (c := Iio) (b := S)
    (fun _ _ ↦ isOpen_Iio) (by
      intro a ha
      obtain ⟨b, hb, hab⟩ := h a ha
      exact mem_iUnion₂.mpr ⟨b, hb, hab⟩)
  refine ⟨D, hd, hc, fun a ha ↦ ?_⟩
  obtain ⟨b, hb, hab⟩ := mem_iUnion₂.mp (hs ha)
  exact ⟨b, hb, le_of_lt hab⟩

/-- A countable cofinal family of cuts gives a countable local base. -/
theorem firstCountable : FirstCountableTopology Space := by
  constructor
  intro A
  obtain ⟨D, hd, hc, hs⟩ := cofinal A.val
  have : Countable D := hc.to_subtype
  let U : Option D → Set Space
    | none => univ
    | some d => cone A d.val
  suffices (𝓝 A).HasBasis (fun _ ↦ True) U from this.isCountablyGenerated
  refine hasBasis_iff.mpr fun V ↦ ⟨fun hv ↦ ?_, ?_⟩
  · rcases basic hv with hall | ⟨a, ha, h⟩
    · exact ⟨none, trivial, fun B _ ↦ hall B⟩
    obtain ⟨b, hb, hab⟩ := hs _ ha
    exact ⟨some ⟨b, hb⟩, trivial, (shrink hab).trans h⟩
  · rintro ⟨_ | d, -, h⟩
    · exact mem_of_superset univ_mem h
    · exact mem_of_superset ((open_cone (hd d.property)).mem_nhds (own A _)) h

private theorem dist_le (q : CompatibleQuasiMetric Space) {D : Space}
    (hac : Prefix A C) (hdb : Prefix D B) : q.d A B ≤ q.d C D := by
  have zero {X Y} (h : Prefix X Y) : q.d X Y = 0 :=
    (q.zero_iff _ _).mpr (specLE_iff_specializes.mp (spec.mpr h))
  have h := q.triangle A C B
  have k := q.triangle C D B
  rw [zero hac, zero_add] at h
  rw [zero hdb, add_zero] at k
  exact h.trans k

/-- A node together with an interval above it reserved for later extensions. -/
private structure Stage where
  node : Space
  lo : ℝ
  hi : ℝ
  below : ∀ x ∈ node.val, x < lo
  gap : lo < hi

private def Next (r s : Stage) : Prop :=
  Prefix r.node s.node ∧ r.lo < s.lo ∧ s.hi < r.hi

private theorem next_stage (q : CompatibleQuasiMetric Space) (ε : ℝ) (r : Stage) :
    ∃ s, Next r s ∧ ∀ t, Next r t → ε ≤ q.d t.node r.node → ε ≤ q.d s.node r.node := by
  by_cases h : ∃ t, Next r t ∧ ε ≤ q.d t.node r.node
  · obtain ⟨t, ht, he⟩ := h
    exact ⟨t, ht, fun _ _ _ ↦ he⟩
  obtain ⟨a, ha, ha'⟩ := exists_between r.gap
  obtain ⟨b, hb, hb'⟩ := exists_between ha'
  exact ⟨⟨r.node, a, b, fun x hx ↦ (r.below x hx).trans ha, hb⟩,
    ⟨refl _, ha, hb'⟩, fun t ht he ↦ (h ⟨t, ht, he⟩).elim⟩

private theorem final_extension (r : ℕ → Stage) (hr : ∀ i, Next (r i) (r (i + 1)))
    {A : Space} (ha : A = join (range fun n ↦ (r n).node))
    (hp : ∀ n, Prefix (r n).node A) :
    ∃ B, ¬Prefix B A ∧ ∀ n, ∃ t, Next (r n) t ∧ t.node = B := by
  have hlo : StrictMono (fun i ↦ (r i).lo) := strictMono_nat_of_lt_succ fun i ↦ (hr i).2.1
  have hhi : StrictAnti (fun i ↦ (r i).hi) := strictAnti_nat_of_succ_lt fun i ↦ (hr i).2.2
  have h (i j : ℕ) : (r i).lo ≤ (r j).hi := by
    rcases le_total i j with hij | hji
    · exact (hlo.monotone hij).trans (r j).gap.le
    · exact (r i).gap.le.trans (hhi.antitone hji)
  let a := ⨆ i, (r i).lo
  have hl (i) : (r i).lo ≤ a :=
    le_ciSup (show BddAbove (range fun j ↦ (r j).lo) from
      ⟨(r 0).hi, forall_mem_range.mpr fun j ↦ h j 0⟩) i
  have hh (i) : a < (r i).hi :=
    lt_of_le_of_lt (ciSup_le fun j ↦ h j (i + 1)) (hr i).2.2
  have hm (x) (hx : x ∈ A.val) : x < a := by
    rw [ha] at hx
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hx
    exact ((r i).below _ hi).trans_le (hl i)
  let B : Space := ⟨insert a A.val⟩
  have hab : Prefix A B := by
    intro x hx y hy
    exact ⟨mem_insert_of_mem _, fun h' ↦ (mem_insert_iff.mp h').resolve_left
      (hy.trans_lt (hm x hx)).ne⟩
  refine ⟨B, fun hba ↦ (hm a (subset hba (mem_insert _ _))).false, fun n ↦ ?_⟩
  obtain ⟨b, hb, hb'⟩ := exists_between (hh n)
  obtain ⟨c, hc, hc'⟩ := exists_between hb'
  have hbelow (x) (hx : x ∈ B.val) : x < b := by
    rcases mem_insert_iff.mp hx with rfl | hx
    · exact hb
    · exact (hm _ hx).trans hb
  exact ⟨⟨B, b, c, hbelow, hc⟩, ⟨trans (hp n) hab, (hl n).trans_lt hb, hc'⟩, rfl⟩

/-- Testing each scale infinitely often yields a contradiction. The union
of the chosen nodes is still properly extendible under every earlier
ceiling, but reverse distances along the branch must tend to zero. -/
theorem not_quasiMetrizable : ¬QuasiMetrizableSpace Space := by
  rintro ⟨q⟩
  let ε (k : ℕ) := 1 / (k + 1 : ℝ)
  choose f hf htest using fun (n : ℕ) ↦ next_stage q (ε n.unpair.1)
  let start : Stage := ⟨⟨∅⟩, 0, 1, fun _ hx ↦ False.elim hx, zero_lt_one⟩
  let r : ℕ → Stage := Nat.rec start f
  have hr (i) : Next (r i) (r (i + 1)) := hf i (r i)
  let u (i) := (r i).node
  have hm {i j} (hij : i ≤ j) : Prefix (u i) (u j) := by
    induction hij with
    | refl => exact refl _
    | step _ ih => exact trans ih (hr _).1
  let A := join (range u)
  have hd : DirectedOn SpecLE (range u) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    exact ⟨u (max i j), mem_range_self _, spec.mpr (hm (le_max_left _ _)),
      spec.mpr (hm (le_max_right _ _))⟩
  obtain ⟨hub, hcl⟩ := join_spec (range_nonempty u) hd
  have hp (i) : Prefix (u i) A := spec.mp (hub.1 _ (mem_range_self i))
  obtain ⟨B, hba, hext⟩ := final_extension r hr (A := A) rfl hp
  have hpos : 0 < q.d B A := lt_of_le_of_ne (q.nonneg B A) fun h ↦ hba
    (spec.mp (specLE_iff_specializes.mpr ((q.zero_iff B A).mp h.symm)))
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt hpos
  obtain ⟨_, hn, N, rfl⟩ := mem_closure_iff_nhds.mp hcl _
    ((q.basis A).mem_of_mem (show 0 < ε k by unfold ε; positivity))
  let n := Nat.pair k N
  obtain ⟨t, ht, he⟩ := hext n
  have hlarge : ε k ≤ q.d t.node (u n) := by
    rw [he]
    exact hk.le.trans (dist_le q (refl B) (hp n))
  have hstep : ε k ≤ q.d (u (n + 1)) (u n) := by
    have heq : n.unpair.1 = k := by simp [n]
    rw [← heq] at hlarge ⊢
    exact htest n (r n) t ht hlarge
  exact hstep.not_gt ((dist_le q (hp (n + 1)) (hm (Nat.right_le_pair k N))).trans_lt hn)

end TopologyByExample.RealEndExtension
