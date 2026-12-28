/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpRowsFusion
public import Mathlib.Topology.Compactness.Lindelof

/-!
# The diamond tower and its Lindelöf space of rows

Code the finite cylinders by countable ordinals. At a correct guess covering
all earlier rows, the local form of any later row makes the same cover work.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DiamondCp

open OrdinalCombinatorics Cardinal

attribute [local instance] levelOrderBot

/-- The two compatibility conditions on the addresses. -/
structure Tower (G : System) : Prop where
  /-- At the new level each address represents itself. -/
  top : ∀ b, ∀ x : Col, x.1 = b → G b x = x.2
  /-- Near each earlier level the new addresses are continuous surjective transforms. -/
  fits : ∀ b, ∀ c < b, Fits G c (G b)

/-- The space of all rows with the subspace topology of the Boolean cube. -/
def space (G : System) : Set (Col → Bool) := ⋃ a, rows G a

private theorem rows_eq {G H : System} {a : Level} (h : ∀ c ≤ a, G c = H c) :
    rows G a = rows H a := by
  have he (c : Level) (hc : c ≤ a) (w : Col → Bool) : LocalRow G c w = LocalRow H c w := by
    unfold LocalRow
    rw [h c hc]
  ext w
  simp only [rows, mem_ofPred_eq]
  exact and_congr_left' (forall_congr' fun c ↦ forall_congr' fun hc ↦ iff_of_eq (he c hc w))

private theorem build (U : Level → Set Box) :
    ∃ G : System, Tower G ∧ ∀ b, Seal G b (U b) (G b) := by
  classical
  let past (b : Level) (p : ∀ c, c < b → Col → Bits) : System :=
    fun c ↦ if h : c < b then p c h else Prod.snd
  let step (b : Level) (p : ∀ c, c < b → Col → Bits) : Col → Bits :=
    if h : Coherent (past b p) b then (fuse h (U b)).choose else Prod.snd
  let G : System := wellFounded_lt.fix step
  have ok (b : Level) : (∀ x : Col, x.1 = b → G b x = x.2) ∧
      (∀ c < b, Fits G c (G b)) ∧ Seal G b (U b) (G b) := by
    induction b using WellFoundedLT.induction with
    | ind b ih =>
      let H := past b fun c _ ↦ G c
      have he (c : Level) (hc : c < b) : H c = G c := dite_eq_left hc
      have hr (d : Level) (hd : d < b) : rows H d = rows G d :=
        rows_eq fun c hc ↦ he _ (hc.trans_lt hd)
      have hh : Coherent H b := by
        intro d hd c hc
        unfold Fits
        rw [he c (hc.trans hd), he d hd]
        exact (ih d hd).2.1 c hc
      have eq : G b = (fuse hh (U b)).choose := by
        have e : G b = step b (fun c _ ↦ G c) := WellFounded.fix_eq _ _ _
        exact e.trans (dite_eq_left hh)
      obtain ⟨ht, hf, hs⟩ := (fuse hh (U b)).choose_spec
      rw [eq]
      refine ⟨ht, fun c hc ↦ ?_, fun hv r hrb u hu t ↦ ?_⟩
      · have f := hf c hc
        unfold Fits at f
        rw [he c hc] at f
        exact f
      · exact hs (fun d hd v hmem ↦ hv d hd v (hr d hd ▸ hmem)) r hrb u
          (by rwa [hr r hrb]) t
  exact ⟨G, ⟨fun b ↦ (ok b).1, fun b ↦ (ok b).2.1⟩, fun b ↦ (ok b).2.2⟩

private theorem coding (h : Diamond) : Nonempty (Box ↪ Level) := by
  have hl : #Level = ℵ₁ := by
    simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0
  have hb : #Bits = ℵ₁ := by
    simp only [mk_arrow, mk_nat, mk_bool, lift_id, two_power_aleph0, h.continuum_hypothesis]
  have : Infinite Level := aleph0_le_mk_iff.mp (hl.symm ▸ aleph0_lt_aleph_one.le)
  have h2 : (2 : Cardinal.{0}) ≤ ℵ₁ := by
    simpa using ((natCast_le_aleph0 (n := 2)).trans aleph0_lt_aleph_one.le)
  rw [← Cardinal.le_def, mk_finset_of_infinite]
  simp only [Col, mk_prod, lift_id, hl, hb, mul_eq_self aleph0_lt_aleph_one.le, mk_bool,
    mul_eq_left aleph0_lt_aleph_one.le h2 two_ne_zero, le_refl]

private theorem hit_later {G : System} {b : Level} {U : Set Box}
    (hb : ⊥ < b) (hs : Seal G b U (G b))
    (hc : ∀ d < b, ∀ u ∈ rows G d, Hit b U u) (w : Col → Bool) (hw : w ∈ space G) :
    Hit b U w := by
  obtain ⟨a, ha⟩ := mem_iUnion.mp hw
  rcases lt_or_ge a b with h | h
  · exact hc a h w ha
  obtain ⟨t, r, hr, he⟩ := ha.1 b h
  have hrb := hr.resolve_right hb.ne'
  obtain ⟨F, hF, hf⟩ := hs hc r hrb (cut r w)
    (cut_mem fun c hcr ↦ ha.1 c (hcr.trans (hrb.le.trans h))) t
  refine ⟨F, hF, fun z hz ↦ ⟨(hf z hz).1, ?_⟩⟩
  rw [← (hf z hz).2]
  by_cases hzr : z.1.1 ≤ r
  · simp [appendTest, cut, hzr]
  · exact (he _ (hf z hz).1.le (.inl (lt_of_not_ge hzr))).trans (ite_eq_right hzr).symm

private theorem box_of_open {U : Set (Col → Bool)} (ho : IsOpen U)
    {w : Col → Bool} (hw : w ∈ U) :
    ∃ F : Box, (∀ z ∈ F, w z.1 = z.2) ∧ ∀ v : Col → Bool, (∀ z ∈ F, v z.1 = z.2) → v ∈ U := by
  classical
  obtain ⟨s, V, hv, hV⟩ := isOpen_pi_iff.mp ho w hw
  let f := fun x ↦ (x, w x)
  refine ⟨s.image f, ?_, fun v h ↦ hV fun x hx ↦ ?_⟩
  · intro z hz
    obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hz
    rfl
  · have he : v x = w x := h _ (Finset.mem_image_of_mem f hx)
    rw [he]
    exact (hv x hx).2

/-- The tower chosen by diamond has a Lindelöf space of rows. -/
theorem exists_tower (h : Diamond) : ∃ G : System, Tower G ∧ LindelofSpace (space G) := by
  classical
  obtain ⟨e⟩ := coding h
  obtain ⟨d⟩ := h
  obtain ⟨G, ht, hs⟩ := build fun b ↦ e ⁻¹' d.guess b
  refine ⟨G, ht, isLindelof_iff_lindelofSpace.mp (isLindelof_of_countable_subcover ?_)⟩
  intro ι U ho hu
  have chooseBox (w : space G) : ∃ F : Box, (∀ z ∈ F, w.val z.1 = z.2) ∧
      ∃ i, ∀ v : Col → Bool, (∀ z ∈ F, v z.1 = z.2) → v ∈ U i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hu w.prop)
    obtain ⟨F, hF, hf⟩ := box_of_open (ho i) hi
    exact ⟨F, hF, i, hf⟩
  choose F hw hi using chooseBox
  let A := range F
  have hbound (a : Level) : ∃ m : Level, ∀ w : space G, w.val ∈ rows G a →
      e (F w) < m ∧ ∀ z ∈ F w, z.1.1 < m := by
    let W := {w : space G | w.val ∈ rows G a}
    have hW : W.Countable := (countable_rows G a).preimage Subtype.val_injective
    obtain ⟨m, hm⟩ := exists_bound_of_countable
      (hW.biUnion fun w _ ↦ (((F w).finite_toSet.image fun z ↦ z.1.1).insert (e (F w))).countable)
    exact ⟨m, fun w h ↦ ⟨hm (mem_iUnion₂.mpr ⟨w, h, .inl rfl⟩), fun z hz ↦
      hm (mem_iUnion₂.mpr ⟨w, h, .inr ⟨z, hz, rfl⟩⟩)⟩⟩
  choose m hm using hbound
  have hcf : Order.cof Level ≠ ℵ₀ := by
    simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using aleph0_lt_aleph_one.ne'
  have hc : IsClub {b | ∀ a < b, m a < b} := IsClub.diag hcf fun a ↦ isClub_Ioi (m a)
  obtain ⟨b, hb, hmb, hpos⟩ := d.stationary (e '' A) (hc.inter hcf (isClub_Ioi ⊥))
  let B := e ⁻¹' d.guess b
  have hB : B.Countable := ((to_countable (Iio b)).mono (d.below b)).preimage e.injective
  have sub : B ⊆ A := by
    intro f hf
    have : e f ∈ d.guess b := hf
    rw [hb] at this
    exact e.injective.mem_set_image.mp this.1
  have old : ∀ a < b, ∀ u ∈ rows G a, Hit b B u := by
    intro a ha u hu
    let w : space G := ⟨u, mem_iUnion.mpr ⟨a, hu⟩⟩
    obtain ⟨he, hz⟩ := hm a w hu
    refine ⟨F w, ?_, fun z h ↦ ⟨(hz z h).trans (hmb a ha), hw w z h⟩⟩
    change e (F w) ∈ d.guess b
    rw [hb]
    exact ⟨mem_image_of_mem _ (mem_range_self w), he.trans (hmb a ha)⟩
  have cover (f : B) : ∃ i, ∀ v : Col → Bool, (∀ z ∈ f.val, v z.1 = z.2) → v ∈ U i := by
    obtain ⟨w, he⟩ := sub f.prop
    rw [← he]
    exact hi w
  choose i hi' using cover
  have : Countable B := hB.to_subtype
  refine ⟨range i, countable_range _, fun w h ↦ ?_⟩
  obtain ⟨f, hf, hfw⟩ := hit_later hpos (hs b) old w h
  exact mem_iUnion₂.mpr ⟨_, mem_range_self (f := i) ⟨f, hf⟩, hi' ⟨f, hf⟩ w fun z hz ↦ (hfw z hz).2⟩

end TopologyByExample.OpenProblems.Resolved.DiamondCp
