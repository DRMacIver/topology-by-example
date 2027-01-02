/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.GroundMove
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CopyMemory
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Localization of colours for the cuts of an iteration

For a countable set W of indices consider the indices remembered by all members of W and the
labels which all members of W use. The conditions supported in these sets form a cut of the
first kind. Adding one index j which belongs to W and is remembered by the other members of W gives
a cut of the second kind. For both kinds, a set read in the cut has the colour k if and only if it
is read from the part of the cut lying at k and not from the part lying in the memory of k.

This file was written by Claude (Anthropic's AI model) working under the direction of Deklan
Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy

open Forcing Forcing.TransitiveModel SplitModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V} {P : ForcingPoset V}
  {X E E₁ E₂ A A₁ A₂ W K a j k x y : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The indices remembered by all members of W. -/
def common (D : Memory V) (W : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun x ↦ ∀ w ∈ W, D.rem w x) D.I

/-- The labels used by all members of W. -/
def commonLab (D : Memory V) (W : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun a ↦ ∀ w ∈ W, D.label w a) D.L

theorem mem_common : x ∈ common D W ↔ x ∈ D.I ∧ ∀ w ∈ W, D.rem w x := ZFSet.mem_sep

theorem mem_commonLab : a ∈ commonLab D W ↔ a ∈ D.L ∧ ∀ w ∈ W, D.label w a := ZFSet.mem_sep

theorem common_mem (hW : W ∈ V) : common D W ∈ V := by
  have hR := D.memR
  unfold common Memory.rem
  exact sep_mem_of_definable (by zfdef) D.memI

theorem commonLab_mem (hW : W ∈ V) : commonLab D W ∈ V := by
  have hA := D.memA
  unfold commonLab Memory.label
  exact sep_mem_of_definable (by zfdef) D.memL

theorem common_insert : common D (insert j W) = common D W ∩ D.memIndices j := by
  ext x
  rw [mem_common, ZFSet.mem_inter, mem_common, D.mem_memIndices]
  simp only [ZFSet.mem_insert_iff, forall_eq_or_imp]
  tauto

theorem commonLab_insert : commonLab D (insert j W) = commonLab D W ∩ D.active j := by
  ext x
  rw [mem_commonLab, ZFSet.mem_inter, mem_commonLab, D.mem_active]
  simp only [ZFSet.mem_insert_iff, forall_eq_or_imp]
  tauto

/-- No member of W is remembered by all members of W. -/
theorem notMem_common (h : x ∈ W) : x ∉ common D W :=
  fun hx ↦ D.irrefl x ((mem_common.1 hx).2 x h)

namespace Supported

variable (S : Supported D P)

/-- Copies into the common memory of W, which fix the members of K. Everything supported in E and A
stays in place. -/
theorem moves_common (hV : V.Countable) (hW : W ∈ V) (hWI : W ⊆ D.I) (hWc : IsCountableIn V W)
    (hE : E ∈ V) (hA : A ∈ V) (hWE : ∀ w ∈ W, w ∉ E) (hsE : common D W ⊆ E)
    (hsA : commonLab D W ⊆ A) (hK : K ∈ V) (hKI : K ⊆ D.I) (hKE : K ⊆ E)
    (hKc : IsCountableIn V K)
    (hi : ∀ e : Memory.Aut D, (∀ x ∈ K, e.i x = x) → ∀ x ∈ E₁, x ∈ D.I → (x ∈ E → e.i x = x) →
      (x ∉ E → e.i x ∈ common D W) → e.i x ∈ E₂)
    (hl : ∀ e : Memory.Aut D, (∀ x ∈ K, e.i x = x) → ∀ a ∈ A₁, a ∈ D.L → (a ∈ A → e.b a = a) →
      (a ∉ A → e.b a ∈ commonLab D W) → e.b a ∈ A₂) :
    Moves P (S.on E A) (S.on E₁ A₁) (S.on E₂ A₂) := by
  intro C hC hCP hCc
  obtain ⟨hh, hhI, hhc, hhs⟩ := S.allIdx_spec hC hCP hCc
  obtain ⟨hb, hbL, hbc, hbs⟩ := S.allLab_spec hC hCP hCc
  have hin : S.allIdx C ∩ E ∈ V := inter_mem hh hE
  have ht : S.allLab C ∩ A ∈ V := inter_mem hb hA
  have hl' {u v : ZFSet.{u}} : u ∩ v ⊆ u := fun _ h ↦ (ZFSet.mem_inter.1 h).1
  have hs : S.allIdx C ∩ E ∪ K ∈ V := union_mem hin hK
  obtain ⟨e, hei, heb, hem, hea⟩ := D.moveMany hV hs
    (fun x hx ↦ (ZFSet.mem_union.1 hx).elim (fun h ↦ hhI (hl' h)) fun h ↦ hKI h)
    (isCountableIn_union hin hK (isCountableIn_of_subset hin hh hl' hhc) hKc)
    ht (hl'.trans hbL) (isCountableIn_of_subset ht hb hl' hbc) hh hhI hhc hb hbL hbc hW hWI hWc
    fun w hw hws ↦ hWE w hw ((ZFSet.mem_union.1 hws).elim (fun h ↦ (ZFSet.mem_inter.1 h).2)
      fun h ↦ hKE h)
  have hKe (x) (hx : x ∈ K) : e.i x = x := hei x (ZFSet.mem_union.2 (.inr hx))
  have hE' {x} (hx : x ∈ S.allIdx C) (hxE : x ∈ E) : e.i x = x :=
    hei x (ZFSet.mem_union.2 (.inl (ZFSet.mem_inter.2 ⟨hx, hxE⟩)))
  have hEn {x} (hx : x ∈ S.allIdx C) (hxE : x ∉ E) : e.i x ∈ common D W :=
    mem_common.2 ⟨(e.i_mem x).2 (hhI hx), (hem x hx fun h ↦ hxE ((ZFSet.mem_union.1 h).elim
      (fun h ↦ (ZFSet.mem_inter.1 h).2) fun h ↦ hKE h)).2⟩
  have hA' {a} (ha : a ∈ S.allLab C) (haA : a ∈ A) : e.b a = a :=
    heb a (ZFSet.mem_inter.2 ⟨ha, haA⟩)
  have hAn {a} (ha : a ∈ S.allLab C) (haA : a ∉ A) : e.b a ∈ commonLab D W :=
    mem_commonLab.2 ⟨(e.b_mem a).2 (hbL ha), (hea a ha fun h ↦ haA (ZFSet.mem_inter.1 h).2).2⟩
  have hon {q E' A'} (hq : q ∈ C) (h₁ : ∀ x ∈ S.idx q, e.i x ∈ E')
      (h₂ : ∀ a ∈ S.lab q, e.b a ∈ A') : (S.act e).fn q ∈ S.on E' A' := by
    refine S.mem_on.2 ⟨((S.act e).mem q).2 (hCP hq), fun x hx ↦ ?_, fun a ha ↦ ?_⟩
    · obtain ⟨z, hz, rfl⟩ := (S.idx_act e q (hCP hq) x).1 hx
      exact h₁ z hz
    · obtain ⟨z, hz, rfl⟩ := (S.lab_act e q (hCP hq) a).1 ha
      exact h₂ z hz
  refine ⟨S.act e, fun q hq hqB ↦ ?_, fun q hq ↦ ?_, fun q hq hqF ↦ ?_⟩
  · obtain ⟨-, h₁, h₂⟩ := S.mem_on.1 hqB
    exact S.fix e q (hCP hq) (fun x hx ↦ hE' (hhs q hq hx) (h₁ hx))
      fun a ha ↦ hA' (hbs q hq ha) (h₂ ha)
  · refine hon hq (fun x hx ↦ ?_) fun a ha ↦ ?_
    · by_cases hxE : x ∈ E
      · rwa [hE' (hhs q hq hx) hxE]
      · exact hsE (hEn (hhs q hq hx) hxE)
    · by_cases haA : a ∈ A
      · rwa [hA' (hbs q hq ha) haA]
      · exact hsA (hAn (hbs q hq ha) haA)
  · obtain ⟨-, h₁, h₂⟩ := S.mem_on.1 hqF
    exact hon hq (fun x hx ↦ hi e hKe x (h₁ hx) (hhI (hhs q hq hx)) (hE' (hhs q hq hx))
      (hEn (hhs q hq hx))) fun a ha ↦ hl e hKe a (h₂ ha) (hbL (hbs q hq ha)) (hA' (hbs q hq ha))
        (hAn (hbs q hq ha))

variable {S}

section First

variable (hV : V.Countable) (hc : HasCCC V P) (hX : X ∈ V) (hG : IsGeneric P G) (hW : W ∈ V)
  (hWI : W ⊆ D.I) (hWc : IsCountableIn V W)

include hV hc hX hG hW hWI hWc

/-- A set read in a cut of the first kind and read at an index outside the cut is read from the
part of the cut in the memory of this index. -/
theorem mem_first_out (hk : k ∈ D.I) (hkW : k ∉ common D W)
    (hy : y ∈ Rd P X G (S.on (common D W) (commonLab D W))) (hyk : y ∈ S.at_ X G k) :
    y ∈ Rd P X G (S.on (common D W ∩ D.memIndices k) (commonLab D W ∩ D.active k)) := by
  have hkV := trans D.memI hk
  have hsub {u v : ZFSet.{u}} : u ∩ v ⊆ u := fun _ h ↦ (ZFSet.mem_inter.1 h).1
  have hE := common_mem (D := D) hW
  have hA := commonLab_mem (D := D) hW
  refine (S.moves_common (W := insert k W) (K := ∅) hV (insert_mem hkV hW) (fun x hx ↦ ?_)
    (isCountableIn_insert hkV hW hWc) hE hA (fun w hw ↦ ?_) (common_insert (D := D) ▸ hsub)
    (commonLab_insert (D := D) ▸ hsub) (empty_mem V) (ZFSet.empty_subset _) (ZFSet.empty_subset _)
    isCountableIn_empty (fun e _ x hx _ h₁ h₂ ↦ ?_) fun e _ a ha _ h₁ h₂ ↦ ?_).localize hc hX
    (S.on_mem hE hA) (S.on_mem (inter_mem hE (D.memIndices_mem hk))
      (inter_mem hA (D.active_mem hk))) hG hy hyk
  · rcases ZFSet.mem_insert_iff.1 hx with rfl | hx
    exacts [hk, hWI hx]
  · rcases ZFSet.mem_insert_iff.1 hw with rfl | hw
    exacts [hkW, notMem_common hw]
  · by_cases hxE : x ∈ common D W
    · rw [h₁ hxE]
      refine ZFSet.mem_inter.2 ⟨hxE, (ZFSet.mem_insert_iff.1 hx).resolve_left ?_⟩
      rintro rfl
      exact hkW hxE
    · exact common_insert (D := D) ▸ h₂ hxE
  · by_cases haA : a ∈ commonLab D W
    · rw [h₁ haA]
      exact ZFSet.mem_inter.2 ⟨haA, ha⟩
    · exact commonLab_insert (D := D) ▸ h₂ haA

/-- A set read in a cut of the first kind and from a set of indices given by a member k of the cut
is read from their common part. -/
theorem mem_first_in (hk : k ∈ common D W)
    (hEk : ∀ e : Memory.Aut D, e.i k = k → ∀ x ∈ E, x ∈ D.I → e.i x ∈ E) (hE : E ∈ V)
    (hy : y ∈ Rd P X G (S.on (common D W) (commonLab D W)))
    (hyk : y ∈ Rd P X G (S.on E (D.active k))) :
    y ∈ Rd P X G (S.on (common D W ∩ E) (commonLab D W ∩ D.active k)) := by
  have hkI := (mem_common.1 hk).1
  have hkV := trans D.memI hkI
  have hE' := common_mem (D := D) hW
  have hA := commonLab_mem (D := D) hW
  refine (S.moves_common (W := W) (K := {k}) hV hW hWI hWc hE' hA (fun w hw ↦ notMem_common hw)
    (fun _ h ↦ h) (fun _ h ↦ h) (singleton_mem hkV) (fun x hx ↦ ZFSet.mem_singleton.1 hx ▸ hkI)
    (fun x hx ↦ ZFSet.mem_singleton.1 hx ▸ hk) (isCountableIn_singleton hkV)
    (fun e he x hx hxI h₁ h₂ ↦ ?_) fun e he a ha haL h₁ h₂ ↦ ?_).localize hc hX
    (S.on_mem hE' hA) (S.on_mem (inter_mem hE' hE) (inter_mem hA (D.active_mem hkI))) hG hy hyk
  · refine ZFSet.mem_inter.2 ⟨?_, hEk e (he k (ZFSet.mem_singleton.2 rfl)) x hx hxI⟩
    by_cases hxE : x ∈ common D W
    · rwa [h₁ hxE]
    · exact h₂ hxE
  · refine ZFSet.mem_inter.2 ⟨?_, D.mem_active.2 ⟨(e.b_mem a).2 haL, ?_⟩⟩
    · by_cases haA : a ∈ commonLab D W
      · rwa [h₁ haA]
      · exact h₂ haA
    · have h := (e.label hkI haL).2 (D.mem_active.1 ha).2
      rwa [he k (ZFSet.mem_singleton.2 rfl)] at h

end First

/-- A set of colours read in the cut given by E and A is described by the conditions in the cut. -/
def Localized (S : Supported D P) (X : ZFSet.{u}) (G : Set ZFSet.{u}) (E A : ZFSet.{u}) : Prop :=
  ∀ k ∈ D.I, S.color X G k ∩ Rd P X G (S.on E A) =
    Rd P X G (S.on (E ∩ own D k) (A ∩ D.active k)) \
      Rd P X G (S.on (E ∩ D.memIndices k) (A ∩ D.active k))

/-- It suffices to localize the sets read at an index and in its memory. -/
theorem Localized.of_subset
    (h₁ : ∀ k ∈ D.I, ∀ y ∈ S.color X G k, y ∈ Rd P X G (S.on E A) →
      y ∈ Rd P X G (S.on (E ∩ own D k) (A ∩ D.active k)))
    (h₂ : ∀ k ∈ D.I, ∀ y ∈ S.past X G k, y ∈ Rd P X G (S.on (E ∩ own D k) (A ∩ D.active k)) →
      y ∈ Rd P X G (S.on (E ∩ D.memIndices k) (A ∩ D.active k))) : S.Localized X G E A := by
  have hi {a b : ZFSet.{u}} : a ∩ b ⊆ a := fun _ h ↦ (ZFSet.mem_inter.1 h).1
  have hi' {a b : ZFSet.{u}} : a ∩ b ⊆ b := fun _ h ↦ (ZFSet.mem_inter.1 h).2
  intro k hk
  ext y
  constructor
  · rintro ⟨hy, hyE⟩
    exact ⟨h₁ k hk y hy hyE, fun hm ↦ hy.2 (Rd.mono (S.on_mono hi' hi') hm)⟩
  · rintro ⟨hy, hyn⟩
    exact ⟨⟨Rd.mono (S.on_mono hi' hi') hy, fun hm ↦ hyn (h₂ k hk y hm hy)⟩,
      Rd.mono (S.on_mono hi hi) hy⟩

/-- Colours are localized in the cuts of the first kind. -/
theorem localized_first (hV : V.Countable) (hc : HasCCC V P) (hX : X ∈ V) (hG : IsGeneric P G)
    (hW : W ∈ V) (hWI : W ⊆ D.I) (hWc : IsCountableIn V W) :
    S.Localized X G (common D W) (commonLab D W) := by
  have hi {a b : ZFSet.{u}} : a ∩ b ⊆ a := fun _ h ↦ (ZFSet.mem_inter.1 h).1
  have hi' {a b : ZFSet.{u}} : a ∩ b ⊆ b := fun _ h ↦ (ZFSet.mem_inter.1 h).2
  refine Localized.of_subset (fun k hk y hy hyE ↦ ?_) fun k hk y hy hyo ↦ ?_
  · by_cases hkW : k ∈ common D W
    · exact mem_first_in hV hc hX hG hW hWI hWc hkW (own_invariant hk) (own_mem hk) hyE hy.1
    · refine Rd.mono (S.on_mono (fun x hx ↦ ?_) fun _ h ↦ h)
        (mem_first_out hV hc hX hG hW hWI hWc hk hkW hyE hy.1)
      exact ZFSet.mem_inter.2 ⟨hi hx, memIndices_subset_own (hi' hx)⟩
  · have hyE := Rd.mono (S.on_mono hi hi) hyo
    by_cases hkW : k ∈ common D W
    · exact mem_first_in hV hc hX hG hW hWI hWc hkW (memIndices_invariant hk)
        (D.memIndices_mem hk) hyE hy
    · exact mem_first_out hV hc hX hG hW hWI hWc hk hkW hyE (S.past_subset_at hy)

section Second

variable (hV : V.Countable) (hc : HasCCC V P) (hX : X ∈ V) (hG : IsGeneric P G) (hW : W ∈ V)
  (hWI : W ⊆ D.I) (hWc : IsCountableIn V W) (hj : j ∈ common D W)

include hV hc hX hG hW hWI hWc hj

/-- A set read in a cut of the second kind and in the memory of its largest index is read without
this index. -/
theorem mem_second_past
    (hy : y ∈ Rd P X G (S.on (insert j (common D (insert j W))) (commonLab D (insert j W))))
    (hyj : y ∈ S.past X G j) :
    y ∈ Rd P X G (S.on (common D (insert j W)) (commonLab D (insert j W))) := by
  obtain ⟨hjI, hjW⟩ := mem_common.1 hj
  have hjV := trans D.memI hjI
  have hi' {a b : ZFSet.{u}} : a ∩ b ⊆ b := fun _ h ↦ (ZFSet.mem_inter.1 h).2
  have hW' : insert j W ∈ V := insert_mem hjV hW
  refine (S.moves_common (W := insert j W) (K := ∅) hV hW' (fun x hx ↦ ?_)
    (isCountableIn_insert hjV hW hWc) (D.memIndices_mem hjI) (D.active_mem hjI) (fun w hw ↦ ?_)
    (common_insert (D := D) ▸ hi') (commonLab_insert (D := D) ▸ hi') (empty_mem V)
    (ZFSet.empty_subset _) (ZFSet.empty_subset _) isCountableIn_empty (fun e _ x hx _ h₁ h₂ ↦ ?_)
    fun e _ a ha _ h₁ h₂ ↦ ?_).localize hc hX (S.on_mem (D.memIndices_mem hjI) (D.active_mem hjI))
    (S.on_mem (common_mem hW') (commonLab_mem hW')) hG hyj hy
  · rcases ZFSet.mem_insert_iff.1 hx with rfl | hx
    exacts [hjI, hWI hx]
  · rw [D.mem_memIndices]
    rcases ZFSet.mem_insert_iff.1 hw with rfl | hw
    · exact fun h ↦ D.irrefl _ h.2
    · exact fun h ↦ D.asymm _ _ h.2 (hjW w hw)
  · by_cases hxj : x ∈ D.memIndices j
    · rw [h₁ hxj]
      refine (ZFSet.mem_insert_iff.1 hx).resolve_left ?_
      rintro rfl
      exact D.irrefl _ (D.mem_memIndices.1 hxj).2
    · exact h₂ hxj
  · have haj : a ∈ D.active j := hi' (commonLab_insert (D := D) ▸ ha)
    rw [h₁ haj]
    exact ha

/-- Colours are localized in the cuts of the second kind. -/
theorem localized_second : S.Localized X G (insert j (common D (insert j W)))
    (commonLab D (insert j W)) := by
  obtain ⟨hjI, hjW⟩ := mem_common.1 hj
  have hjV := trans D.memI hjI
  have hi {a b : ZFSet.{u}} : a ∩ b ⊆ a := fun _ h ↦ (ZFSet.mem_inter.1 h).1
  have hi' {a b : ZFSet.{u}} : a ∩ b ⊆ b := fun _ h ↦ (ZFSet.mem_inter.1 h).2
  have hW' : insert j W ∈ V := insert_mem hjV hW
  have hWI' : insert j W ⊆ D.I := fun x hx ↦ by
    rcases ZFSet.mem_insert_iff.1 hx with rfl | hx
    exacts [hjI, hWI hx]
  have hWc' := isCountableIn_insert hjV hW hWc
  have hE₁ : common D (insert j W) ⊆ D.memIndices j := common_insert (D := D) ▸ hi'
  have hA₁ : commonLab D (insert j W) ⊆ D.active j := commonLab_insert (D := D) ▸ hi'
  have hins {u v : ZFSet.{u}} : u ⊆ insert v u := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hown : insert j (common D (insert j W)) ⊆ own D j := fun x hx ↦ by
    rcases ZFSet.mem_insert_iff.1 hx with rfl | hx
    exacts [ZFSet.mem_insert _ _, memIndices_subset_own (hE₁ hx)]
  have hfirst := localized_first (S := S) hV hc hX hG hW' hWI' hWc'
  have hmov : Movable D := D.movable hV
  -- a set read in the cut and at an index whose own part omits j is read without j
  have hdown {k y} (hjk : j ∉ own D k) (hyk : y ∈ S.at_ X G k)
      (hy : y ∈ Rd P X G (S.on (insert j (common D (insert j W))) (commonLab D (insert j W)))) :
      y ∈ Rd P X G (S.on (common D (insert j W)) (commonLab D (insert j W))) :=
    mem_second_past hV hc hX hG hW hWI hWc hj hy
      (mem_past hmov hc hX hG hjI hjk hyk (Rd.mono (S.on_mono hown hA₁) hy))
  refine Localized.of_subset (fun k hk y hy hyE ↦ ?_) fun k hk y hy hyo ↦ ?_
  · by_cases hkj : k = j
    · subst hkj
      refine Rd.mono (S.on_mono (fun x hx ↦ ZFSet.mem_inter.2 ⟨hx, hown hx⟩) fun a ha ↦
        ZFSet.mem_inter.2 ⟨ha, hA₁ ha⟩) hyE
    by_cases hjk : j ∈ own D k
    · -- then k is outside the cut and gives no colour to y
      have hr := (D.mem_memIndices.1 ((ZFSet.mem_insert_iff.1 hjk).resolve_left (Ne.symm hkj))).2
      have hkc : k ∉ insert j (common D (insert j W)) := fun h ↦ by
        rcases ZFSet.mem_insert_iff.1 h with h | h
        · exact hkj h
        · exact D.asymm _ _ hr (D.mem_memIndices.1 (hE₁ h)).2
      exact (hy.2 (mem_past hmov hc hX hG hk hkc hyE hy.1)).elim
    · have h : y ∈ S.color X G k ∩ Rd P X G (S.on (common D (insert j W))
          (commonLab D (insert j W))) := ⟨hy, hdown hjk hy.1 hyE⟩
      rw [hfirst k hk] at h
      exact Rd.mono (S.on_mono (fun x hx ↦ ZFSet.mem_inter.2 ⟨hins (hi hx), hi' hx⟩)
        fun _ h ↦ h) h.1
  · have hyE := Rd.mono (S.on_mono hi hi) hyo
    by_cases hkj : k = j
    · subst hkj
      exact Rd.mono (S.on_mono (fun x hx ↦ ZFSet.mem_inter.2 ⟨hins hx, hE₁ hx⟩) fun a ha ↦
        ZFSet.mem_inter.2 ⟨ha, hA₁ ha⟩) (mem_second_past hV hc hX hG hW hWI hWc hj hyE hy)
    by_cases hjk : j ∈ own D k
    · have hr := (D.mem_memIndices.1 ((ZFSet.mem_insert_iff.1 hjk).resolve_left (Ne.symm hkj))).2
      refine Rd.mono (S.on_mono (fun x hx ↦ ZFSet.mem_inter.2 ⟨hi hx,
        (ZFSet.mem_insert_iff.1 (hi' hx)).resolve_left ?_⟩) fun _ h ↦ h) hyo
      rintro rfl
      rcases ZFSet.mem_insert_iff.1 (hi hx) with h | h
      · exact hkj h
      · exact D.asymm _ _ hr (D.mem_memIndices.1 (hE₁ h)).2
    · have hy₁ := hdown hjk (S.past_subset_at hy) hyE
      refine Rd.mono (S.on_mono (fun x hx ↦ ZFSet.mem_inter.2 ⟨hins (hi hx), hi' hx⟩) fun _ h ↦ h)
        (?_ : y ∈ Rd P X G (S.on (common D (insert j W) ∩ D.memIndices k)
          (commonLab D (insert j W) ∩ D.active k)))
      by_cases hkW : k ∈ common D (insert j W)
      · exact mem_first_in hV hc hX hG hW' hWI' hWc' hkW (memIndices_invariant hk)
          (D.memIndices_mem hk) hy₁ hy
      · exact mem_first_out hV hc hX hG hW' hWI' hWc' hk hkW hy₁ (S.past_subset_at hy)

end Second

end Supported

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
