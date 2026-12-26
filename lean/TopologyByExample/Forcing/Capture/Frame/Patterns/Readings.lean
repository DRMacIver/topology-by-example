/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Seal

/-!
# Reading product antichains on marked conditions

Pair each assignment with a label in a ground set carrying an
incompatibility relation. A name for an antichain gives a definable
relation between preparation conditions and pairs. A marked condition
reads a pair if the preparation condition forces its membership and the
assignment is contained in the distinguished assignment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {D Z p a b s t v y z w : ZFSet.{u}} {hD : D ∈ V}
variable {F I : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Distinct elements of an antichain in the ground relation form a countable set. -/
@[nolint unusedArguments]
def Thin (V : Set ZFSet.{u}) [TransitiveModel V] (Z : ZFSet.{u})
    (I : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ B ∈ V, B ⊆ Z → (∀ z ∈ B, ∀ w ∈ B, z ≠ w → I z w) → IsCountableIn V B

private def Last (T Z : ZFSet.{u}) (I : ZFSet.{u} → ZFSet.{u} → Prop)
    (y y' : ZFSet.{u}) : Prop :=
  ∀ s ∈ T, ∀ t ∈ T, ∀ z ∈ Z, ∀ w ∈ Z, y = ZFSet.pair s z → y' = ZFSet.pair t w → I z w

private theorem last_thin {T : ZFSet.{u}} (hT : T ∈ V) (hi : ∀ z ∈ Z, ¬ I z z)
    (hc : Thin V Z I) : Thin V (ZFSet.prod T Z) (Last T Z I) := by
  intro B hB hsub hpairs
  have hz {s z} (hs : ZFSet.pair s z ∈ B) := ZFSet.pair_mem_prod.mp (hsub hs)
  have hrc : IsCountableIn V (ran B) := by
    refine hc _ (ran_mem hB) (fun _ h ↦ (hz (mem_ran.mp h).choose_spec).2) ?_
    intro z h₁ w h₂ hne
    obtain ⟨s, hs⟩ := mem_ran.mp h₁
    obtain ⟨t, ht⟩ := mem_ran.mp h₂
    exact hpairs _ hs _ ht (fun he ↦ hne (ZFSet.pair_inj.mp he).2)
      _ (hz hs).1 _ (hz ht).1 _ (hz hs).2 _ (hz ht).2 rfl rfl
  refine SouslinPair.countable_of_relation hB (ran_mem hB) hrc
    (R := fun y z ↦ ∃ s ∈ T, y = ZFSet.pair s z) (by zfdef) ?_ ?_
  · intro y hy
    obtain ⟨s, hs, z, -, rfl⟩ := ZFSet.mem_prod.mp (hsub hy)
    exact ⟨z, mem_ran.mpr ⟨s, hy⟩, s, hs, rfl⟩
  · rintro y hy y' hy' z _ ⟨s, hs, rfl⟩ ⟨t, ht, rfl⟩
    exact of_not_not fun hne ↦ hi _ (hz hy).2
      (hpairs _ hy _ hy' hne s hs t ht _ (hz hy).2 _ (hz hy').2 rfl rfl)

/-- The forced members with agreeing assignments must have incompatible
second coordinates, unless they are equal. -/
def Safe (_hD : D ∈ V) (Z : ZFSet.{u}) (I F : ZFSet.{u} → ZFSet.{u} → Prop) (a : ZFSet.{u}) :=
  ∀ s ∈ assignments V D, ∀ t ∈ assignments V D, ∀ z ∈ Z, ∀ w ∈ Z,
    F a (ZFSet.pair s z) → F a (ZFSet.pair t w) →
    ZFSet.pair s z ≠ ZFSet.pair t w → Agree s t → I z w

/-- Agreement of two internal relations is definable. -/
theorem agree_def : Definable2 V Agree := by
  have h : Definable2 V (fun s t ↦ ∀ i ∈ V, ∀ j ∈ V, ∀ k ∈ V,
      ZFSet.pair i j ∈ s → ZFSet.pair i k ∈ t → j = k) := by zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  constructor
  · intro ha i j k hij hik
    exact ha i (trans (dom_mem (hρ 0)) (mem_dom.mpr ⟨j, hij⟩))
      j (trans (ran_mem (hρ 0)) (mem_ran.mpr ⟨i, hij⟩))
      k (trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨i, hik⟩)) hij hik
  · exact fun ha i _ j _ k _ ↦ ha i j k

/-- Safety is definable from the name and the ground relation. -/
theorem safe_def (hD : D ∈ V) (hZ : Z ∈ V) (hI : Definable2 V I) (hF : Definable2 V F) :
    Definable1 V (Safe hD Z I F) := by
  have h := assignments_mem (wide := false) hD
  unfold Safe
  zfdef [agree_def (V := V), hI, hF]

private def Reads (hD : D ∈ V) (Z p : ZFSet.{u}) (F : ZFSet.{u} → ZFSet.{u} → Prop)
    (x y : ZFSet.{u}) : Prop :=
  ∃ a ∈ (prep hD).P, ∃ s ∈ assignments V D, x = ZFSet.pair a s ∧ p ⊆ a ∧ F a y ∧
    ∃ t ∈ assignments V D, ∃ z ∈ Z, y = ZFSet.pair t z ∧ t ⊆ s

private theorem reads_iff (h : Marked hD a s) (ht : t ∈ assignments V D) (hz : z ∈ Z) :
    Reads hD Z p F (ZFSet.pair a s) (ZFSet.pair t z) ↔ p ⊆ a ∧ F a (ZFSet.pair t z) ∧ t ⊆ s := by
  constructor
  · rintro ⟨b, -, v, -, hx, hp, hF, t', -, z', -, hy, ht'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hy
    exact ⟨hp, hF, ht'⟩
  · exact fun h' ↦ ⟨_, h.family, _, h.assignment, rfl, h'.1, h'.2.1, t, ht, z, hz, rfl, h'.2.2⟩

private theorem reads_pair (hp : p ∈ (prep hD).P)
    (hs : ∀ a ∈ (prep hD).P, (prep hD).Le a p → Safe hD Z I F a)
    (hm : ∀ b a, (prep hD).Le b a → ∀ y, F a y → F b y) :
    ∀ x ∈ marked hD, ∀ x' ∈ marked hD,
      ((pairOrder hD).Le x x' ∨ (pairOrder hD).Le x' x) →
      ∀ y ∈ ZFSet.prod (assignments V D) Z, ∀ y' ∈ ZFSet.prod (assignments V D) Z,
        Reads hD Z p F x y → Reads hD Z p F x' y' → y ≠ y' → Last (assignments V D) Z I y y' := by
  intro x hx x' hx' hl y _ y' _ h h' hn s hs' t ht z hz w hw hy hy'
  subst y y'
  obtain ⟨a, u, rfl, ha⟩ := marked_cases hx
  obtain ⟨b, v, rfl, hb⟩ := marked_cases hx'
  obtain ⟨hpa, hf, hsu⟩ := (reads_iff ha hs' hz).mp h
  obtain ⟨hpb, hg, htv⟩ := (reads_iff hb ht hw).mp h'
  rcases hl with hl | hl
  · have hl' := prodPoset_le_iff.mp hl
    have hvu := ((hb.le_iff ha).mp hl).2
    exact hs a ha.family (prep_le.mpr ⟨ha.family, hp, hpa⟩) s hs' t ht z hz w hw
      hf (hm a b hl'.1 _ hg) hn fun i j k hj hk ↦
        ((mem_assignments hD).mp ha.assignment).2.2.1.2 i j k (hsu hj) (hvu (htv hk))
  · have hl' := prodPoset_le_iff.mp hl
    have huv := ((ha.le_iff hb).mp hl).2
    exact hs b hb.family (prep_le.mpr ⟨hb.family, hp, hpb⟩) s hs' t ht z hz w hw
      (hm b a hl'.1 _ hf) hg hn fun i j k hj hk ↦
        ((mem_assignments hD).mp hb.assignment).2.2.1.2 i j k (huv (hsu hj)) (htv hk)


/-- Below a refinement, one countable ground set contains all pairs whose
membership can be forced with their assignment in the preparation condition. -/
theorem seal_readings (hp : p ∈ (prep hD).P) (hZ : Z ∈ V)
    (hi : ∀ z ∈ Z, ¬ I z z) (hc : Thin V Z I) (hF : Definable2 V F)
    (hs : ∀ a ∈ (prep hD).P, (prep hD).Le a p → Safe hD Z I F a)
    (hm : ∀ b a, (prep hD).Le b a → ∀ y, F a y → F b y) :
    ∃ q ∈ (prep hD).P, (prep hD).Le q p ∧
      ∃ B ∈ ctbl V (ZFSet.prod (assignments V D) Z),
        ∀ b ∈ (prep hD).P, (prep hD).Le b q → ∀ t ∈ b, ∀ z ∈ Z,
          F b (ZFSet.pair t z) → ZFSet.pair t z ∈ B := by
  have hpm := (mem_prep.mp hp).1
  have hP := (prep hD).P_mem
  have hT := assignments_mem (wide := false) hD
  have hR : Definable2 V (Reads hD Z p F) := by
    unfold Reads
    zfdef [hF]
  obtain ⟨r, hr⟩ := exists_mark hp
  obtain ⟨a, s, ha, hpa, -, B, hB, hall⟩ := seal_marked hr (prod_mem hT hZ) hR
    (last_thin hT hi hc) (reads_pair hp hs hm)
  refine ⟨_, ha.insert.mem_left, ha.insert.trans (prep_le.mpr ⟨ha.family, hp, hpa⟩),
    B, hB, fun b hb hl t ht z hz hf ↦ ?_⟩
  have hab : a ⊆ b := fun _ h ↦ (prep_le.mp hl).2.2 (ZFSet.mem_insert_of_mem _ h)
  have hsb := (prep_le.mp hl).2.2 (ZFSet.mem_insert s a)
  have hco := (mem_prep.mp hb).2.2.2
  have ht' := (mem_prep.mp hb).2.1 ht
  obtain ⟨e, he, hd, h⟩ := exists_edit hD ha.assignment ht' (hco _ hsb _ ht)
  have hu := union_assignment hD (ha.edit he).assignment ht' h
  obtain ⟨u, hbu, hsub⟩ := exists_marked hb hu fun v hv ↦
    ((hco s hsb v hv).overlay (edit_coherent hD he v)).union (hco t ht v hv)
  exact hall e he hd b u hbu hab (fun _ h ↦ hsub (ZFSet.mem_union.mpr (.inl h)))
    _ (ZFSet.pair_mem_prod.mpr ⟨ht', hz⟩)
    ((reads_iff hbu ht' hz).mpr ⟨fun _ h ↦ hab (hpa h), hf,
      fun _ h ↦ hsub (ZFSet.mem_union.mpr (.inr h))⟩)

end TopologyByExample.Forcing.CapturePatterns
