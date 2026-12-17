/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer042
public import VaughtConjecture.Layer061
public import VaughtConjecture.Layer082

/-!
# `VaughtConjecture.Layer086`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.DonorSlotAssembly
section _Consolidated_001

/-! # A jointly consistent slot layer retaining actual old occurrences

All slot controllers are supplied simultaneously, with literal old readings
and one fresh column. Every old occurrence remains a distinct occurrence even
when sources coincide. The common old profile respects the unchanged old rows.
Every lawful old input and independent fresh value has a joint whole-layer
section. Arbitrary row-layer ambients have an actual dominating controller.

This does not add intermediate mixed scopes or prove a bountiful cell scheme.
Full-index availability is proved; proper-index availability and original-cap
lifting are separate obligations.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.DonorSlotAssembly

open Transform Value ExtOrd FreshSourceSlots

variable {X : Type*} [Fintype X]

abbrev Occ (X : Type*) [Fintype X] := Option X ⊕ Fin (Fintype.card X + 1)

def old (d : X) : Occ X := .inl (some d)
def fresh : Occ X := .inl none
def controller (j : Fin (Fintype.card X + 1)) : Occ X := .inr j

open Classical in
/-- This map is only a proof device. The carrier remains `Occ X`, not its image. -/
noncomputable def position (E : X → ExtOrd) : Occ X → SlotControllerFamily.Point (Fintype.card X)
  | .inl none => SlotControllerFamily.fresh
  | .inl (some d) => if E d = ⊥ then SlotControllerFamily.bottomPoint
      else SlotControllerFamily.old ⟨rank E d, rank_lt_card E d⟩
  | .inr j => SlotControllerFamily.controller j

noncomputable def row (E : X → ExtOrd) (q : Fin (Fintype.card X + 1))
    (d : Occ X) : ExtOrd := SlotControllerFamily.row q (position E d)

theorem old_reading (E : X → ExtOrd) (q : Fin (Fintype.card X + 1)) (d : X) :
    row E q (old d) = oldSource E d := by
  classical
  by_cases hd : E d = ⊥
  · simp [row, old, position, hd, SlotControllerFamily.row, SlotControllerFamily.bottomPoint,
      SlotControllerFamily.index, SlotControllerFamily.value, oldSource, oldBlock, source]
  · simp [row, old, position, hd, SlotControllerFamily.row, SlotControllerFamily.old,
      SlotControllerFamily.index, SlotControllerFamily.value, oldSource, oldBlock, source]

theorem fresh_reading (E : X → ExtOrd) (q : Fin (Fintype.card X + 1)) :
    row E q fresh = SeparatedGradeOne.band (2 * q.val + 1) := by
  simp [row, fresh, position, SlotControllerFamily.row, SlotControllerFamily.fresh,
    SlotControllerFamily.index, SlotControllerFamily.value]

theorem diagonal (E : X → ExtOrd) (q : Fin (Fintype.card X + 1)) :
    row E q (controller q) = SeparatedGradeOne.band (ownerBlock X) := by
  simp [row, controller, position, SlotControllerFamily.row, SlotControllerFamily.value,
    SlotControllerFamily.height, ownerBlock]

theorem base_reading (E : X → ExtOrd) (q : Fin (Fintype.card X + 1)) (d : Option X) :
    row E q (.inl d) = FreshSourceSlots.row E q.val d := by
  cases d with
  | none => exact fresh_reading E q
  | some d => exact old_reading E q d

def Joint (E : X → ExtOrd) (p : Occ X → ExtOrd) : Prop :=
  (∀ d, SelfVis 1 (p d)) ∧
  (∀ c, TransformsTo (fun _ : Occ X => 1) (row E c)
    (fun d => min (p d) (p (controller c)))) ∧
  ∀ d, ∃ c, p d ≤ p (controller c)

theorem pull_joint (E : X → ExtOrd) {p : SlotControllerFamily.Point (Fintype.card X) → ExtOrd}
    (hp : SlotControllerFamily.Joint p) : Joint E (fun d => p (position E d)) := by
  refine ⟨fun d => hp.1 _, ?_, ?_⟩
  · intro c
    exact (hp.2.2.1 c).reindex (position E)
  · intro d
    exact hp.2.2.2 (position E d)

theorem rows_joint (E : X → ExtOrd) (q : Fin (Fintype.card X + 1)) : Joint E (row E q) :=
  pull_joint E (SlotControllerFamily.rows_joint q)

theorem row_coded (E : X → ExtOrd) (q : Fin (Fintype.card X + 1)) (d : Occ X) :
    IsCodedLabel 1 (row E q d) := SlotControllerFamily.value_coded _

/-- Source order, visibility and bottom flags suffice for joint respect in
this particular family. This is proved from its explicit cross-readings. -/
theorem ordered_joint (E : X → ExtOrd) (q : Fin (Fintype.card X + 1)) (p : Occ X → ExtOrd)
    (hv : ∀ d, SelfVis 1 (p d)) (hb : ∀ d, row E q d = ⊥ → p d = ⊥)
    (hm : ∀ d e, row E q d ≤ row E q e → p d ≤ p e) : Joint E p := by
  have ht : TransformsTo (fun _ : Occ X => 1) (row E q) p := by
    apply SlotControllerFamily.transforms_of_table
    · exact hv
    · intro d hd
      apply hb d
      change SlotControllerFamily.value (SlotControllerFamily.index q (position E d)) = ⊥
      rw [hd]
      rfl
    · intro d e h
      exact hm d e (SlotControllerFamily.value_mono h)
  obtain ⟨f, hf, hfbot, hfvis, he⟩ := SlotControllerFamily.table_of_transform ht
  have hj := pull_joint E
    (SlotControllerFamily.label_joint q f hf hfbot (fun _ => hfvis _))
  have hfun : (fun d => SlotControllerFamily.label q f (position E d)) = p := funext he
  rwa [hfun] at hj

/-- Arbitrary ordered old inputs and independent fresh readings have a
simultaneous section across all controllers, with a prescribed serving diagonal. -/
theorem exists_section {E p : X → ExtOrd} {v U : ExtOrd}
    (hp : ∀ d, SelfVis 1 (p d)) (hv : SelfVis 1 v) (hU : SelfVis 1 U)
    (horder : ∀ d e, E d ≤ E e → p d ≤ p e) (hbot : ∀ d, E d = ⊥ → p d = ⊥)
    (hpU : ∀ d, p d ≤ U) (hvU : v ≤ U) :
    ∃ r : Occ X → ExtOrd, Joint E r ∧ (∀ d, r (old d) = p d) ∧ r fresh = v ∧
      ∃ j, r (controller j) = U := by
  obtain ⟨j, hj⟩ := exists_slot_with_owner hp hv hU horder hbot hpU hvU
  let inc : Option (Option X) → Occ X := FreeDiagonal.append Sum.inl (controller j)
  have hread : ∀ d, row E j (inc d) =
      FreeDiagonal.append (FreshSourceSlots.row E j.val)
        (SeparatedGradeOne.band (ownerBlock X)) d := by
    rintro (_ | d)
    · exact diagonal E j
    · exact base_reading E j d
  have ht : TransformsTo (fun _ : Option (Option X) => 1)
      (fun d => SlotControllerFamily.value
        (SlotControllerFamily.index j (position E (inc d))))
      (FreeDiagonal.append (FreeDiagonal.append p v) U) := by
    change TransformsTo _ (fun d => row E j (inc d)) _
    simpa only [hread] using hj
  obtain ⟨f, hm, hb, hf, hliteral⟩ := SlotControllerFamily.table_of_transform ht
  let r : Occ X → ExtOrd := fun d => SlotControllerFamily.label j f (position E d)
  refine ⟨r, pull_joint E (SlotControllerFamily.label_joint j f hm hb (fun _ => hf _)),
    fun d => hliteral (some (some d)), hliteral (some none), j, hliteral none⟩

theorem Joint.exists_dominator {E : X → ExtOrd} {p : Occ X → ExtOrd} (hp : Joint E p) :
    ∃ q, ∀ d, p d ≤ p (controller q) := by
  obtain ⟨q, hq⟩ := Finite.exists_max (fun q : Fin (Fintype.card X + 1) => p (controller q))
  refine ⟨q, ?_⟩
  intro d
  obtain ⟨j, hj⟩ := hp.2.2 d
  exact hj.trans (hq j)

/-- Every row-layer ambient, not only a selected section, has a whole-table
ordered representation at an actual dominating controller. -/
theorem Joint.exists_shape {E : X → ExtOrd} {p : Occ X → ExtOrd} (hp : Joint E p) :
    ∃ q f, Monotone f ∧ f 0 = ⊥ ∧ (∀ i, SelfVis 1 (f i)) ∧
      ∀ d, p d = f (SlotControllerFamily.index q (position E d)) := by
  obtain ⟨q, hq⟩ := hp.exists_dominator
  have hl := hp.2.1 q
  have he : (fun d => min (p d) (p (controller q))) = p :=
    funext (fun d => min_eq_left (hq d))
  rw [he] at hl
  obtain ⟨f, hm, hb, hv, hf⟩ := SlotControllerFamily.table_of_transform hl
  exact ⟨q, f, hm, hb, hv, fun d => (hf d).symm⟩

section ActualDonor

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {o : Cell D} [Fintype (D.below (D.cell o))]

theorem old_restriction_respects (hc : sem.IsConsistent) (ho : D.grade o = 1)
    (j : Fin (Fintype.card (D.below (D.cell o)) + 1)) :
    RespectsSemanticsBelow sem (D.cell o) (fun d => row (sem.E o) j (old d)) := by
  simpa only [old_reading] using DonorFreshSlots.donor_profile_respects hc ho

/-- Simultaneous whole-layer sections retain every actual old occurrence and
the independent fresh value; no new-controller locality is an input. -/
theorem lawful_section {p : D.below (D.cell o) → ExtOrd} {v U : ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell o) p) (hu : DonorSourceRefinement.UniqueAt o)
    (ho : D.grade o = 1) (hv : SelfVis 1 v) (hU : SelfVis 1 U)
    (hpU : p (DonorSourceRefinement.owner o) ≤ U) (hvU : v ≤ U) :
    ∃ r : Occ (D.below (D.cell o)) → ExtOrd, Joint (sem.E o) r ∧
      (∀ d, r (old d) = p d) ∧ r fresh = v ∧ ∃ j, r (controller j) = U := by
  apply exists_section
  · intro d
    simpa only [DonorFreshSlots.grade_one ho d] using (hp.orderly d).symm
  · exact hv
  · exact hU
  · exact DonorFreshSlots.lawful_order hp hu ho
  · exact DonorFreshSlots.lawful_bottom hp hu ho
  · intro d
    exact (DonorSourceRefinement.label_le_owner hp hu d
      ((DonorFreshSlots.grade_one ho d).trans ho.symm)).trans hpU
  · exact hvU

end ActualDonor

end VaughtConjecture.Knight.DonorSlotAssembly

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.SlotActiveCoverage
section _Consolidated_002

/-! # An ambient-active slot covering the complete prescribed base

Among the slots fitting the new old/fresh prescription, choose one nearest
the ambient's actual branch. If it were inactive, moving one step toward that
branch would still fit: below the cap all prescribed readings are pinned.
Thus the whole-face coverage test succeeds for every row-layer ambient.

This is not yet capped lifting: inactive auxiliary controller readings must
also be retained by a whole section, and that is not asserted here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.SlotActiveCoverage

open Transform Value ExtOrd FreshSourceSlots DonorSlotAssembly

variable {X : Type*} [Fintype X]

def Fits (E p : X → ExtOrd) (v : ExtOrd) (j : Fin (Fintype.card X + 1)) : Prop :=
  ∀ d, E d ≠ ⊥ → (rank E d < j.val → p d ≤ v) ∧ (j.val ≤ rank E d → v ≤ p d)

theorem exists_fits (E p : X → ExtOrd) (v : ExtOrd)
    (horder : ∀ d e, E d ≤ E e → p d ≤ p e) : ∃ j, Fits E p v j := by
  refine ⟨⟨chooseSlot E p v, Nat.lt_succ_of_le (chooseSlot_le E p v)⟩, ?_⟩
  intro d hd
  exact ⟨fun h => before_slot horder h, fun h => after_slot hd h⟩

theorem old_index (E : X → ExtOrd) (q : Fin (Fintype.card X + 1)) (d : X)
    (hd : E d ≠ ⊥) :
    SlotControllerFamily.index q (position E (old d)) = 2 * rank E d + 2 := by
  simp only [position, old, ite_eq_right hd, SlotControllerFamily.old,
    SlotControllerFamily.index]

/-- A nearest fitting slot is ambient-active whenever the prescription reaches
the cap. Every old occurrence and the fresh occurrence participate in agreement. -/
theorem exists_active_fits {E p : X → ExtOrd} {v γ : ExtOrd} {a : Occ X → ExtOrd}
    (ha : Joint E a) (horder : ∀ d e, E d ≤ E e → p d ≤ p e)
    (hcap : ∀ d : Option X, min (a (.inl d)) γ = min (FreeDiagonal.append p v d) γ)
    (hreaches : ∃ d : Option X, γ ≤ FreeDiagonal.append p v d) :
    ∃ j, Fits E p v j ∧ γ ≤ a (controller j) := by
  classical
  obtain ⟨q, f, hm, _, _, hf⟩ := ha.exists_shape
  let S := Finset.univ.filter (Fits E p v)
  have hS : S.Nonempty := by
    obtain ⟨j, hj⟩ := exists_fits E p v horder
    exact ⟨j, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hj⟩⟩
  obtain ⟨j, hjS, hjmin⟩ := Finset.exists_min_image S
    (fun j => (j.val - q.val) + (q.val - j.val)) hS
  have hj : Fits E p v j := (Finset.mem_filter.mp hjS).2
  refine ⟨j, hj, ?_⟩
  by_contra hn
  have hlow : a (controller j) < γ := not_le.mp hn
  rcases lt_trichotomy j q with hjq | heq | hqj
  · let k : Fin (Fintype.card X + 1) := ⟨j.val + 1, by have hq := q.isLt; omega⟩
    have hk : Fits E p v k := by
      intro d hd
      refine ⟨?_, fun h => (hj d hd).2 (by dsimp [k] at h; omega)⟩
      intro hdk
      by_cases hdj : rank E d < j.val
      · exact (hj d hd).1 hdj
      have hdj : rank E d = j.val := by dsimp [k] at hdk; omega
      have he : a (old d) = a (controller j) := by
        rw [hf (old d), hf (controller j), old_index E q d hd]
        simp only [controller, position, SlotControllerFamily.controller,
          SlotControllerFamily.index, SlotControllerFamily.cross,
          ite_eq_right (ne_of_gt hjq), ite_eq_left hjq, hdj]
      have hdf : a (old d) ≤ a fresh := by
        rw [hf (old d), hf fresh, old_index E q d hd]
        apply hm
        change 2 * rank E d + 2 ≤ 2 * q.val + 1
        have hval : j.val < q.val := hjq
        omega
      have hpfix : p d = a (old d) :=
        ((FullRowLifting.cap_eq_iff_profile _ _ _).mp (hcap (some d)).symm).1
          (he.trans_lt hlow)
      rw [hpfix]
      calc
        a (old d) = min (a (old d)) γ := (min_eq_left (he.trans_lt hlow).le).symm
        _ ≤ min (a fresh) γ := min_le_min_right _ hdf
        _ = min v γ := hcap none
        _ ≤ v := min_le_left _ _
    have hcloser := hjmin k (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hk⟩)
    have hval : j.val < q.val := hjq
    dsimp [k] at hcloser
    omega
  · subst j
    obtain ⟨d, hd⟩ := hreaches
    have hact : γ ≤ a (.inl d) := by
      have he := hcap d
      rw [min_eq_right hd] at he
      exact min_eq_right_iff.mp he
    have hdom : a (.inl d) ≤ a (controller q) := by
      rw [hf (.inl d), hf (controller q)]
      change f (SlotControllerFamily.index q (position E (.inl d))) ≤
        f (SlotControllerFamily.index q (SlotControllerFamily.controller q))
      rw [SlotControllerFamily.index_diagonal]
      exact hm (SlotControllerFamily.index_le_height q _)
    exact (not_le_of_gt hlow) (hact.trans hdom)
  · let k : Fin (Fintype.card X + 1) := ⟨j.val - 1, by have hj' := j.isLt; omega⟩
    have hk : Fits E p v k := by
      intro d hd
      refine ⟨fun h => (hj d hd).1 (by dsimp [k] at h; omega), ?_⟩
      intro hkd
      by_cases hjd : j.val ≤ rank E d
      · exact (hj d hd).2 hjd
      have hdj : rank E d = j.val - 1 := by dsimp [k] at hkd; omega
      have he : a fresh = a (controller j) := by
        rw [hf fresh, hf (controller j)]
        simp only [fresh, controller, position, SlotControllerFamily.fresh,
          SlotControllerFamily.controller,
          SlotControllerFamily.index, SlotControllerFamily.cross,
          ite_eq_right (ne_of_lt hqj), ite_eq_right (not_lt_of_gt hqj)]
      have hfd : a fresh ≤ a (old d) := by
        rw [hf fresh, hf (old d), old_index E q d hd]
        apply hm
        change 2 * q.val + 1 ≤ 2 * rank E d + 2
        have hval : q.val < j.val := hqj
        omega
      have hvfix : v = a fresh :=
        ((FullRowLifting.cap_eq_iff_profile _ _ _).mp (hcap none).symm).1
          (he.trans_lt hlow)
      rw [hvfix]
      calc
        a fresh = min (a fresh) γ := (min_eq_left (he.trans_lt hlow).le).symm
        _ ≤ min (a (old d)) γ := min_le_min_right _ hfd
        _ = min (p d) γ := hcap (some d)
        _ ≤ p d := min_le_left _ _
    have hcloser := hjmin k (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hk⟩)
    have hval : q.val < j.val := hqj
    dsimp [k] at hcloser
    omega

/-- Fitting has the literal faithful whole-face consequence, not merely
pairwise separation. The old bottom pattern remains explicit. -/
theorem fits_transforms {E p : X → ExtOrd} {v : ExtOrd}
    (j : Fin (Fintype.card X + 1)) (hj : Fits E p v j)
    (hp : ∀ d, SelfVis 1 (p d)) (hv : SelfVis 1 v)
    (horder : ∀ d e, E d ≤ E e → p d ≤ p e) (hbot : ∀ d, E d = ⊥ → p d = ⊥) :
    TransformsTo (fun _ : Option X => 1) (fun d => DonorSlotAssembly.row E j (.inl d))
      (FreeDiagonal.append p v) := by
  classical
  have hvisible : ∀ d : Option X, SelfVis 1 (FreeDiagonal.append p v d) := by
    rintro (_ | d)
    · exact hv
    · exact hp d
  have hb : ∀ d : Option X, blocks E j.val d = none → FreeDiagonal.append p v d = ⊥ := by
    rintro (_ | d) h
    · cases h
    · by_cases hd : E d = ⊥
      · exact hbot d hd
      · simp only [blocks, oldBlock, ite_eq_right hd, Option.some_ne_none] at h
  have ho : ∀ d e : Option X, source (blocks E j.val d) ≤ source (blocks E j.val e) →
      FreeDiagonal.append p v d ≤ FreeDiagonal.append p v e := by
    intro d e h
    cases d with
    | none =>
      cases e with
      | none => exact le_rfl
      | some e =>
        by_cases he : E e = ⊥
        · have hh : SeparatedGradeOne.band (2 * j.val + 1) ≤ ⊥ := by
            simpa only [blocks, oldBlock, ite_eq_left he, source] using h
          exact False.elim ((not_ofOrd_le_bot _) hh)
        · have hh : 2 * j.val + 1 ≤ 2 * rank E e + 2 := by
            apply (band_le_iff _ _).mp
            simpa only [blocks, oldBlock, ite_eq_right he, source] using h
          exact (hj e he).2 (by omega)
    | some d =>
      cases e with
      | none =>
        by_cases hd : E d = ⊥
        · change p d ≤ v
          rw [hbot d hd]
          exact bot_le
        · have hh : 2 * rank E d + 2 ≤ 2 * j.val + 1 := by
            apply (band_le_iff _ _).mp
            simpa only [blocks, oldBlock, ite_eq_right hd, source] using h
          exact (hj d hd).1 (by omega)
      | some e => exact horder d e ((oldSource_le_iff E d e).mp h)
  apply (decoder_witness (blocks E j.val) (FreeDiagonal.append p v) hvisible).transformsTo
  intro d
  rw [base_reading, gTop_of_le le_rfl, min_top_right]
  exact (decoder_read _ _ ho hb d).symm

/-- The entire old/fresh prescription is covered by one ambient-active row.
This proves the coverage acceptance test, not preservation of auxiliary caps. -/
theorem active_whole_face_coverage {E p : X → ExtOrd} {v γ : ExtOrd}
    {a : Occ X → ExtOrd} (ha : Joint E a)
    (hp : ∀ d, SelfVis 1 (p d)) (hv : SelfVis 1 v)
    (horder : ∀ d e, E d ≤ E e → p d ≤ p e) (hbot : ∀ d, E d = ⊥ → p d = ⊥)
    (hcap : ∀ d : Option X, min (a (.inl d)) γ = min (FreeDiagonal.append p v d) γ)
    (hreaches : ∃ d : Option X, γ ≤ FreeDiagonal.append p v d) :
    ∃ j, γ ≤ a (controller j) ∧
      TransformsTo (fun _ : Option X => 1) (fun d => DonorSlotAssembly.row E j (.inl d))
        (FreeDiagonal.append p v) := by
  obtain ⟨j, hj, hact⟩ := exists_active_fits ha horder hcap hreaches
  exact ⟨j, hact, fits_transforms j hj hp hv horder hbot⟩

end VaughtConjecture.Knight.SlotActiveCoverage

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.SlotCappedLifting
section _Consolidated_003

/-! # Original-cap lifting across the whole slot row layer

A fitting ambient-active slot orders the ambient's capped trace. The proved
least-order completion extends the prescribed old/fresh labels and retains
every auxiliary controller's cap. Joint lawfulness follows from the explicit
cross-readings. Bottom and top caps are included; the cap is never raised.

The protected old/fresh inventory is a boundary, not asserted to be a lower
domain of an assembled scheme. Proper mixed scopes and their rows remain absent.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.SlotCappedLifting

open Transform Value ExtOrd DonorSlotAssembly SlotActiveCoverage FullRowLifting

variable {X : Type*} [Fintype X]

private theorem transform_order {Y : Type*} {s t : Y → ExtOrd}
    (h : TransformsTo (fun _ : Y => 1) s t) (d e : Y) (hde : s d ≤ s e) : t d ≤ t e := by
  obtain ⟨g, σ, _, _, _, hm, _, hr⟩ := h
  rw [hr d, hr e]
  exact min_le_min_right _ (hm hde)

private theorem transform_bottom {Y : Type*} {s t : Y → ExtOrd}
    (h : TransformsTo (fun _ : Y => 1) s t) (d : Y) (hd : s d = ⊥) : t d = ⊥ := by
  obtain ⟨g, σ, _, _, hb, _, _, hr⟩ := h
  rw [hr d, hd, hb, min_bot_left]

/-- All old and fresh outputs remain literal and every ambient auxiliary cap
is preserved, from an arbitrary jointly lawful ambient of the row layer. -/
theorem lift {E p : X → ExtOrd} {v γ : ExtOrd} {a : Occ X → ExtOrd}
    (ha : Joint E a) (hp : ∀ d, SelfVis 1 (p d)) (hv : SelfVis 1 v) (hγ : SelfVis 1 γ)
    (horder : ∀ d e, E d ≤ E e → p d ≤ p e) (hbot : ∀ d, E d = ⊥ → p d = ⊥)
    (hag : ∀ d : Option X, min (a (.inl d)) γ = min (FreeDiagonal.append p v d) γ) :
    ∃ r : Occ X → ExtOrd, Joint E r ∧ (∀ d, min (r d) γ = min (a d) γ) ∧
      ∀ d : Option X, r (.inl d) = FreeDiagonal.append p v d := by
  classical
  by_cases hreach : ∃ d : Option X, γ ≤ FreeDiagonal.append p v d
  swap
  · refine ⟨a, ha, fun _ => rfl, ?_⟩
    intro d
    have hd : FreeDiagonal.append p v d < γ := lt_of_not_ge (fun h => hreach ⟨d, h⟩)
    exact ((cap_eq_iff_profile _ _ _).mp (hag d)).1 hd
  obtain ⟨j, hact, hface⟩ := active_whole_face_coverage ha hp hv horder hbot hag hreach
  let q : Occ X → ExtOrd := fun d => min (a d) γ
  have htrace : TransformsTo (fun _ : Occ X => 1) (row E j) q := by
    have ht := (ha.2.1 j).cap (fun _ => le_rfl) hγ
    have he : ∀ d, min (min (a d) (a (controller j))) γ = min (a d) γ := by
      intro d
      rw [min_assoc, min_eq_right hact]
    simpa only [he] using ht
  have hpvis : ∀ d : Option X, SelfVis 1 (FreeDiagonal.append p v d) := by
    rintro (_ | d)
    · exact hv
    · exact hp d
  have hqvis : ∀ d, SelfVis 1 (q d) := fun d => selfVis_min (ha.1 d) hγ
  have hcheck : Propagation.Check (row E j) Sum.inl (FreeDiagonal.append p v) q γ :=
    Propagation.check_of_compatible_order (transform_order hface) (transform_order htrace)
      (transform_bottom hface) (transform_bottom htrace)
      (fun d => by simpa only [q, min_assoc, min_self] using hag d)
  let r := Propagation.close (row E j) Sum.inl (FreeDiagonal.append p v) q γ
  have hrvis : ∀ d, SelfVis 1 (r d) :=
    Propagation.close_visible (row E j) Sum.inl hpvis hqvis hγ
  refine ⟨r, ordered_joint E j r hrvis hcheck.2.2
    (fun _ _ h => Propagation.close_order _ _ _ _ _ h), ?_, ?_⟩
  · intro d
    have hh : min (r d) γ = min (q d) γ := by
      apply (cap_eq_iff_profile _ _ _).mpr
      constructor
      · intro hd
        apply le_antisymm (hcheck.1 d hd)
        have hl := Propagation.cap_le_close (row E j) Sum.inl (FreeDiagonal.append p v) q γ d
        rwa [min_eq_left hd.le] at hl
      · intro hd
        have hl := Propagation.cap_le_close (row E j) Sum.inl (FreeDiagonal.append p v) q γ d
        rwa [min_eq_right hd] at hl
    simpa only [q, min_assoc, min_self] using hh
  · intro d
    exact le_antisymm (hcheck.2.1 d)
      (Propagation.prescribed_le_close (row E j) Sum.inl (FreeDiagonal.append p v) q γ d)

section ActualDonor

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {o : Cell D} [Fintype (D.below (D.cell o))]

/-- The source-order and bottom conditions come from actual old lawfulness
at a unique grade-one donor, not from a restriction on the prescribed labels. -/
theorem lawful_lift {p : D.below (D.cell o) → ExtOrd} {v γ : ExtOrd}
    {a : Occ (D.below (D.cell o)) → ExtOrd}
    (ha : Joint (sem.E o) a) (hp : RespectsSemanticsBelow sem (D.cell o) p)
    (hu : DonorSourceRefinement.UniqueAt o) (ho : D.grade o = 1)
    (hv : SelfVis 1 v) (hγ : SelfVis 1 γ)
    (hag : ∀ d : Option (D.below (D.cell o)),
      min (a (.inl d)) γ = min (FreeDiagonal.append p v d) γ) :
    ∃ r : Occ (D.below (D.cell o)) → ExtOrd, Joint (sem.E o) r ∧
      (∀ d, min (r d) γ = min (a d) γ) ∧
      ∀ d : Option (D.below (D.cell o)), r (.inl d) = FreeDiagonal.append p v d := by
  apply lift ha
  · intro d
    simpa only [DonorFreshSlots.grade_one ho d] using (hp.orderly d).symm
  · exact hv
  · exact hγ
  · exact DonorFreshSlots.lawful_order hp hu ho
  · exact DonorFreshSlots.lawful_bottom hp hu ho
  · exact hag

end ActualDonor

end VaughtConjecture.Knight.SlotCappedLifting

end

end _Consolidated_003
