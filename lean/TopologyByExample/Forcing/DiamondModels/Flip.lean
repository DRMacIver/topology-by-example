/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Unpredictable.Twin
public import TopologyByExample.Forcing.DiamondModels.Image
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetIteration.Truth

/-!
# Moving the generic filter at one coordinate

Suppose that the iterand at the coordinate `γ` is always symmetric for an involution `Φ` of the
ground model. If we replace the generic filter at this coordinate by its image under `Φ`, then we
get another generic filter for the stage `γ + 1`. This is a definable involution of the generic
filters of this stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiamondModels

open TransitiveModel PPointLimit LaverHitting.Successor Unpredictable

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {γ B Φ : ZFSet.{u}}
  {hγ : γ ∈ κ} {hs : insert γ γ ∈ insert κ κ} {A K H : Set ZFSet.{u}}

/-- The iterand at the coordinate `γ` is symmetric in each extension. -/
@[expose] def SymmetricAt (S : CSIterSpec M κ) (hγ : γ ∈ κ) (B Φ : ZFSet.{u}) : Prop :=
  ∀ K (hK : IsGeneric (stage S hγ) K), Symmetric ((csIterStageQ M S hγ).eval hK) B Φ

/-- A name for a poset is a name for each larger poset. -/
theorem isName_up {P Q τ : ZFSet.{u}} (h : P ⊆ Q) (hτ : IsName P τ) : IsName Q τ := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with | _ o ih
  refine isName_iff.mpr fun z hz ↦ ?_
  obtain ⟨σ, p, rfl, hp, hσ⟩ := isName_iff.mp hτ z hz
  exact ⟨σ, p, rfl, h hp, ih σ.rank (hr ▸ rank_lt_of_pair_mem_left hz) hσ rfl⟩

/-- The value of a name over the stage `γ`. -/
theorem val_upTo' (hγ : γ ∈ κ) (_ : IsGeneric (P S hs) A) {τ : ZFSet.{u}}
    (hτ : IsName (P S (ZFSet.mem_insert_of_mem κ hγ)).P τ) :
    val (upTo S (ZFSet.mem_insert_of_mem κ hγ) A) τ = val A τ :=
  Unpredictable.val_congr (A := (P S (ZFSet.mem_insert_of_mem κ hγ)).P)
    (G := upTo S (ZFSet.mem_insert_of_mem κ hγ) A) (H := A)
    (fun _ hp ↦ ⟨fun h ↦ h.2, fun h ↦ ⟨hp, h⟩⟩) hτ

/-- The last coordinate of a joint filter. -/
theorem coord_join (hs : insert γ γ ∈ insert κ κ) (hK : IsGeneric (stage S hγ) K)
    (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H) :
    coord (RandomGuess.join S hs K H) γ = H := by
  have hγi := ZFSet.mem_insert_of_mem κ hγ
  have hJ := join_generic hs hK hH
  have hval {r : ZFSet.{u}} (hr : r ∈ (P S hs).P) (hd : γ ∈ dom r) :
      val (RandomGuess.join S hs K H) (apply r γ) = val K (apply r γ) := by
    rw [← val_upTo' hγ hJ (coord_name hs (ZFSet.mem_insert _ _) hr hd hγi).2,
      upTo_join hs hK hH]
  ext T
  constructor
  · rintro ⟨r, hr, hd, rfl⟩
    rw [hval hr.1 hd]
    exact hr.2.2 hd
  · intro hT
    obtain ⟨r, h1, h2, h3, -, h4⟩ := RandomGuess.exists_realize hs hK hK.one_mem (hH.subset hT)
    exact ⟨r, ⟨h1, h3, fun _ ↦ h4.symm ▸ hT⟩, h2, (hval h1 h2).trans h4⟩

/-- A generic filter for the stage `γ + 1` is given by its two parts. -/
theorem eq_join (hγ : γ ∈ κ) (hA : IsGeneric (P S hs) A) :
    A = RandomGuess.join S hs (upTo S (ZFSet.mem_insert_of_mem κ hγ) A) (coord A γ) := by
  have hγi := ZFSet.mem_insert_of_mem κ hγ
  have hv {p : ZFSet.{u}} (hp : p ∈ (P S hs).P) (hd : γ ∈ dom p) :=
    val_upTo' hγ hA (coord_name hs (ZFSet.mem_insert _ _) hp hd hγi).2
  ext p
  constructor
  · intro hp
    have hpP := hA.subset hp
    obtain ⟨h1, h2⟩ := (mem_succ_iff hγ hA hpP).mp hp
    exact ⟨hpP, h1, fun hd ↦ (hv hpP hd).symm ▸ h2 hd⟩
  · rintro ⟨hpP, h1, h2⟩
    exact (mem_succ_iff hγ hA hpP).mpr ⟨h1, fun hd ↦ hv hpP hd ▸ h2 hd⟩

/-- The filter obtained by moving the coordinate `γ`. -/
@[expose] def shift (S : CSIterSpec M κ) (hs : insert γ γ ∈ insert κ κ) (B Φ : ZFSet.{u})
    (A : Set ZFSet.{u}) : Set ZFSet.{u} :=
  {p | p ∈ (P S hs).P ∧ restrict p γ ∈ A ∧ (γ ∈ dom p → img B Φ (val A (apply p γ)) ∈ coord A γ)}

/-- The filter is obtained by moving its second part. -/
theorem shift_eq (hγ : γ ∈ κ) (hA : IsGeneric (P S hs) A) : shift S hs B Φ A =
    RandomGuess.join S hs (upTo S (ZFSet.mem_insert_of_mem κ hγ) A)
      (moved ((csIterStageQ M S hγ).eval
        (upTo_generic (ZFSet.mem_insert_of_mem κ hγ) subset_succ hA)).P B Φ (coord A γ)) := by
  have hγi := ZFSet.mem_insert_of_mem κ hγ
  have hK := upTo_generic hγi subset_succ hA
  ext p
  refine and_congr_right fun hp ↦ ?_
  have hr : restrict p γ ∈ (P S hγi).P := res_mem hγi hp
  refine (and_congr_left' (b := restrict p γ ∈ upTo S hγi A)
    ⟨fun h ↦ ⟨hr, h⟩, fun h ↦ h.2⟩).trans (and_congr_right fun h1 ↦ forall_congr' fun hd ↦ ?_)
  obtain ⟨h2, h3⟩ := coord_name hs (ZFSet.mem_insert _ _) hp hd hγi
  rw [val_upTo' hγ hA h3]
  refine (and_iff_right ?_).symm
  have h4 := (((mem_csIterP S hs).mp hp).2.2.2.2 γ (ZFSet.mem_insert _ _) hd).2
  rw [← val_upTo' hγ hA h3, (csIterStageQ M S hγ).eval_P]
  exact (truth_mem hK h2 (csIterStageQ M S hγ).Q_P_mem h3 (csIterStageQ M S hγ).Q_P_name).mpr
    ⟨_, h1, h4⟩

section

variable (hI : IsInvolution B Φ) (hB : B ∈ M.carrier) (hΦ : Φ ∈ M.carrier)
  (hS : SymmetricAt S hγ B Φ) (hA : IsGeneric (P S hs) A)

include hI hB hΦ hS hA

theorem moved_coord_generic : IsGeneric ((csIterStageQ M S hγ).eval
    (upTo_generic (ZFSet.mem_insert_of_mem κ hγ) subset_succ hA))
      (moved ((csIterStageQ M S hγ).eval
        (upTo_generic (ZFSet.mem_insert_of_mem κ hγ) subset_succ hA)).P B Φ (coord A γ)) := by
  have hK := upTo_generic (ZFSet.mem_insert_of_mem κ hγ) subset_succ hA
  have hsub := subset_genericExtension (stage S hγ) hK.one_mem
  exact moved_generic hI (hS _ hK) (hsub hB) (hsub hΦ) (coord_generic hγ hA)

theorem shift_generic : IsGeneric (P S hs) (shift S hs B Φ A) := by
  rw [shift_eq hγ hA]
  exact join_generic hs _ (moved_coord_generic hI hB hΦ hS hA)

theorem upTo_shift : upTo S (ZFSet.mem_insert_of_mem κ hγ) (shift S hs B Φ A) =
    upTo S (ZFSet.mem_insert_of_mem κ hγ) A := by
  rw [shift_eq hγ hA]
  exact upTo_join hs _ (moved_coord_generic hI hB hΦ hS hA)

theorem coord_shift : coord (shift S hs B Φ A) γ = moved ((csIterStageQ M S hγ).eval
    (upTo_generic (ZFSet.mem_insert_of_mem κ hγ) subset_succ hA)).P B Φ (coord A γ) := by
  rw [shift_eq hγ hA]
  exact coord_join hs _ (moved_coord_generic hI hB hΦ hS hA)

theorem shift_shift : shift S hs B Φ (shift S hs B Φ A) = A := by
  have hA' := shift_generic hI hB hΦ hS hA
  have hu := upTo_shift hI hB hΦ hS hA
  have hK := upTo_generic (ZFSet.mem_insert_of_mem κ hγ) subset_succ hA
  have hP : ∀ K (h : IsGeneric (stage S hγ) K), K = upTo S (ZFSet.mem_insert_of_mem κ hγ) A →
      ((csIterStageQ M S hγ).eval h).P = ((csIterStageQ M S hγ).eval hK).P := by
    rintro K h rfl
    rfl
  rw [shift_eq hγ hA', hP _ _ hu, hu, coord_shift hI hB hΦ hS hA,
    moved_moved hI (hS _ hK) (coord_generic hγ hA).subset]
  exact (eq_join hγ hA).symm

end

/-! ### A name -/

/-- A condition puts the element `s` of the ground model into the set with the name `τ`. -/
private def Puts (S : CSIterSpec M κ) (hs : insert γ γ ∈ insert κ κ) (r s τ : ZFSet.{u}) : Prop :=
  ForcesMem (P S hs) r (check (P S hs).one s) τ

private theorem puts_def : Definable3 M.carrier (Puts S hs) := by
  have h2 := definable3_forcesMem (P S hs)
  have h3 := definable2_check (P S hs).one_mem
  refine (DefinablePred.ex ((h3.reindex (fun | 0 => 2 | _ => 0)).and
    (h2.reindex (fun | 0 => 1 | 1 => 0 | _ => 3)))).of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨c, -, hc, h⟩
    change ForcesMem (P S hs) (ρ 0) c (ρ 2) at h
    have hc : c = check (P S hs).one (ρ 1) := hc
    subst hc
    exact h
  · exact fun h ↦ ⟨_, check_mem (P S hs).one_mem (hρ 1), rfl, h⟩

/-- A set which contains all values of conditions. -/
private noncomputable def values (S : CSIterSpec M κ) (hs : insert γ γ ∈ insert κ κ) : ZFSet.{u} :=
  ZFSet.sUnion (ZFSet.sUnion (ZFSet.sUnion (P S hs).P))

private theorem values_mem : values S hs ∈ M.carrier :=
  sUnion_mem (sUnion_mem (sUnion_mem (P S hs).P_mem))

private theorem mem_values {p T : ZFSet.{u}} (hp : p ∈ (P S hs).P) (h : ZFSet.pair γ T ∈ p) :
    T ∈ values S hs :=
  ZFSet.mem_sUnion.mpr ⟨{γ, T}, ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr ⟨p, hp, h⟩,
    by simp [ZFSet.pair]⟩, by simp⟩

/-- The condition `q` puts `p` into the new filter. -/
private def Rel (S : CSIterSpec M κ) (hs : insert γ γ ∈ insert κ κ) (B Φ p q : ZFSet.{u}) : Prop :=
  (P S hs).Le q (restrict p γ) ∧ ∀ T ∈ values S hs, ZFSet.pair γ T ∈ p →
    ∃ q' ∈ (P S hs).P, (P S hs).Le q q' ∧ ∃ T' ∈ values S hs, ZFSet.pair γ T' ∈ q' ∧
      ∀ r ∈ (P S hs).P, (P S hs).Le r q → ∀ s ∈ B, ∀ t ∈ B, ZFSet.pair s t ∈ Φ →
        Puts S hs r s T' → Puts S hs r t T

private theorem rel_def (hB : B ∈ M.carrier) (hΦ : Φ ∈ M.carrier) :
    Definable2 M.carrier (Rel S hs B Φ) := by
  have hP := (P S hs).P_mem
  have hγM : γ ∈ M.carrier := trans (csIter_mem_M S hs) (ZFSet.mem_insert _ _)
  have h1 := definable_le (P S hs)
  have h2 := puts_def (S := S) (hs := hs)
  have h3 := values_mem (S := S) (hs := hs)
  unfold Rel
  zfdef [h1, h2]

private theorem check_inj {o x y : ZFSet.{u}} (h : check o x = check o y) : x = y := by
  have h1 := val_check (G := ({o} : Set ZFSet.{u})) (Set.mem_singleton o) x
  rw [h, val_check (Set.mem_singleton o)] at h1
  exact h1.symm

private theorem exists_name (hB : B ∈ M.carrier) (hΦ : Φ ∈ M.carrier) :
    ∃ ν ∈ M.carrier, IsName (P S hs).P ν ∧ ∀ A, IsGeneric (P S hs) A → ∀ p, p ∈ val A ν ↔
      p ∈ (P S hs).P ∧ ∃ q ∈ A, Rel S hs B Φ p q := by
  let o := (P S hs).one
  have ho : o ∈ M.carrier := (P S hs).one_mem
  have hP := (P S hs).P_mem
  have hc := dom_mem (check_mem ho hP)
  have hR := rel_def (S := S) (hs := hs) hB hΦ
  have h3 := definable2_check ho
  have hd : Definable2 M.carrier fun c q ↦ ∃ p ∈ (P S hs).P, c = check o p ∧ Rel S hs B Φ p q :=
    DefinablePred.bex_const trans hP ((h3.reindex (fun | 0 => 0 | _ => 1)).and
      (hR.reindex (fun | 0 => 0 | _ => 2)))
  have hm {z : ZFSet.{u}} : z ∈ ZFSet.pairSep (fun c q ↦ ∃ p ∈ (P S hs).P, c = check o p ∧
      Rel S hs B Φ p q) (dom (check o (P S hs).P)) (P S hs).P ↔ ∃ p ∈ (P S hs).P,
        ∃ q ∈ (P S hs).P, z = ZFSet.pair (check o p) q ∧ Rel S hs B Φ p q := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨_, -, q, hq, rfl, p, hp, rfl, h⟩
      exact ⟨p, hp, q, hq, rfl, h⟩
    · rintro ⟨p, hp, q, hq, rfl, h⟩
      exact ⟨_, mem_dom.mpr ⟨o, mem_check.mpr ⟨p, hp, rfl⟩⟩, q, hq, rfl, p, hp, rfl, h⟩
  refine ⟨_, pairSep_mem hd hc hP, isName_iff.mpr fun z hz ↦ ?_, fun A hA p ↦ ?_⟩
  · obtain ⟨p, -, q, hq, rfl, -⟩ := hm.mp hz
    exact ⟨_, _, rfl, hq, isName_check (P S hs).one_mem_P p⟩
  · rw [mem_val]
    constructor
    · rintro ⟨c, q, h, hq, rfl⟩
      obtain ⟨p, hp, q', -, he, hr⟩ := hm.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [val_check hA.one_mem]
      exact ⟨hp, q, hq, hr⟩
    · rintro ⟨hp, q, hq, hr⟩
      exact ⟨_, q, hm.mpr ⟨p, hp, q, hA.subset hq, rfl, hr⟩, hq, val_check hA.one_mem p⟩

private theorem rel_iff (hI : IsInvolution B Φ) (hB : B ∈ M.carrier) (hΦ : Φ ∈ M.carrier)
    (hS : SymmetricAt S hγ B Φ) (hA : IsGeneric (P S hs) A) {p : ZFSet.{u}}
    (hp : p ∈ (P S hs).P) : (∃ q ∈ A, Rel S hs B Φ p q) ↔ p ∈ shift S hs B Φ A := by
  have hγi := ZFSet.mem_insert_of_mem κ hγ
  have hi := ZFSet.mem_insert γ γ
  have hK := upTo_generic hγi subset_succ hA
  have hsym := hS _ hK
  have hH := coord_generic hγ hA
  have ho := (P S hs).one_mem
  have hc (s : ZFSet.{u}) := isName_check (P S hs).one_mem_P s
  have hfun {q : ZFSet.{u}} (hq : q ∈ (P S hs).P) := ((mem_csIterP S hs).mp hq).2.1
  have hname {q : ZFSet.{u}} (hq : q ∈ (P S hs).P) (hd : γ ∈ dom q) : apply q γ ∈ M.carrier ∧
      IsName (P S hs).P (apply q γ) := by
    obtain ⟨h1, h2⟩ := coord_name hs hi hq hd hγi
    exact ⟨h1, isName_up (fun x hx ↦ mem_mono hs subset_succ hx) h2⟩
  have hcoord {T : ZFSet.{u}} (hT : T ∈ coord A γ) : T ⊆ B := hsym.sub T (hH.subset hT)
  constructor
  · rintro ⟨q, hq, hle, h⟩
    refine ⟨hp, hA.upward hq hle.mem_right hle, fun hd ↦ ?_⟩
    have hpT := pair_apply_mem (hfun hp) hd
    obtain ⟨q', hq', hqq, T', -, hT', h1⟩ := h _ (mem_values hp hpT) hpT
    have hqA := hA.upward hq hq' hqq
    have hd' := mem_dom.mpr ⟨_, hT'⟩
    obtain rfl := apply_eq_of_mem (hfun hq') hT'
    have hX : val A (apply q' γ) ∈ coord A γ := ⟨q', hqA, hd', rfl⟩
    have hpP : val A (apply p γ) ∈ ((csIterStageQ M S hγ).eval hK).P := by
      have h4 := (((mem_csIterP S hs).mp hp).2.2.2.2 γ hi hd).2
      obtain ⟨h2, h3⟩ := coord_name hs hi hp hd hγi
      rw [← val_upTo' hγ hA h3, (csIterStageQ M S hγ).eval_P]
      exact (truth_mem hK h2 (csIterStageQ M S hγ).Q_P_mem h3 (csIterStageQ M S hγ).Q_P_name).mpr
        ⟨_, ⟨res_mem hγi hp, hA.upward hq hle.mem_right hle⟩, h4⟩
    have hiP := hsym.img _ hpP
    refine hH.upward hX hiP ((hsym.le _ _).mpr ⟨hH.subset hX, hiP, fun s hs' ↦ ?_⟩)
    have hsB := hcoord hX hs'
    obtain ⟨t, hst⟩ := hI.total s hsB
    have htB := (ZFSet.pair_mem_prod.mp (hI.sub hst)).2
    have hsM := trans hB hsB
    have htM := trans hB htB
    obtain ⟨a, ha, haf⟩ := (truth_mem hA (check_mem ho hsM) (hname hq' hd').1 (hc s)
      (hname hq' hd').2).mp (by rwa [val_check hA.one_mem])
    obtain ⟨r, hr, hra, hrq⟩ := hA.directed ha hq
    have h2 := h1 r (hA.subset hr) hrq s hsB t htB hst (ForcesMem.mono haf hra)
    have h3 := (truth_mem hA (check_mem ho htM) (hname hp hd).1 (hc t) (hname hp hd).2).mpr
      ⟨r, hr, h2⟩
    rw [val_check hA.one_mem] at h3
    exact hI.mem_img.mpr ⟨t, h3, hI.symm hst⟩
  · rintro ⟨-, h1, h2⟩
    by_cases hd : γ ∈ dom p
    · obtain ⟨q', hq', hd', he⟩ := h2 hd
      have hq'P := hA.subset hq'
      obtain ⟨E, -, hEf, hEt⟩ := exists_forcing_relation M (P S hs)
        (names := [apply q' γ, apply p γ]) (consts := [Φ])
        (PureDelta0.ball_pair_mem 4 ((PureDelta0.mem 1 4).imp (PureDelta0.mem 0 5))).toPureFormula
        (Z := insert ∅ ∅) (insert_mem (empty_mem _) (empty_mem _))
        (by simpa using ⟨hname hq'P hd', hname hp hd⟩) (by simpa using hΦ)
      have h0 : (∅ : ZFSet.{u}) ∈ (insert ∅ ∅ : ZFSet.{u}) := ZFSet.mem_insert _ _
      obtain ⟨a, ha, haE⟩ := (hEt A hA ∅ h0).mp fun s t hst hs' ↦ by
        change ZFSet.pair s t ∈ Φ at hst
        change s ∈ val A (apply q' γ) at hs'
        change t ∈ val A (apply p γ)
        rw [he] at hs'
        exact (hI.mem_img_iff (hI.symm hst)).mp hs'
      have hf := ((hEf a ∅).mp haE).2.2
      obtain ⟨b, hb, hba, hbq⟩ := hA.directed ha hq'
      obtain ⟨q, hq, hqb, hqp⟩ := hA.directed hb h1
      have hT' := pair_apply_mem (hfun hq'P) hd'
      refine ⟨q, hq, hqp, fun T _ hT ↦ ⟨q', hq'P, hqb.trans hbq, _, mem_values hq'P hT', hT',
        fun r hr hrq s hsB t htB hst hF ↦ ?_⟩⟩
      obtain rfl := apply_eq_of_mem (hfun hp) hT
      refine (forcesMem_iff_forall_generic M (P S hs) hr (check_mem ho (trans hB htB))
        (hname hp hd).1 (hc t) (hname hp hd).2).mpr fun G hG hrG ↦ ?_
      have h3 := (forcesMem_iff_forall_generic M (P S hs) hr (check_mem ho (trans hB hsB))
        (hname hq'P hd').1 (hc s) (hname hq'P hd').2).mp hF G hG hrG
      rw [val_check hG.one_mem] at h3 ⊢
      exact hf G hG (hG.upward hrG (hA.subset ha) ((hrq.trans hqb).trans hba)) s t hst h3
    · exact ⟨_, h1, .refl (hA.subset h1), fun T _ hT ↦ (hd (mem_dom.mpr ⟨T, hT⟩)).elim⟩

/-- **Moving the coordinate `γ` is a definable involution of the generic filters.** -/
theorem exists_flip (hI : IsInvolution B Φ) (hB : B ∈ M.carrier) (hΦ : Φ ∈ M.carrier)
    (hS : SymmetricAt S hγ B Φ) :
    ∃ F : Flip (P S hs), ∀ A, IsGeneric (P S hs) A → F.map A = shift S hs B Φ A := by
  obtain ⟨ν, hν, hn, hv⟩ := exists_name (S := S) (hs := hs) hB hΦ
  have key {A : Set ZFSet.{u}} (hA : IsGeneric (P S hs) A) :
      {p | p ∈ val A ν} = shift S hs B Φ A := by
    ext p
    refine (hv A hA p).trans ⟨fun ⟨hp, h⟩ ↦ (rel_iff hI hB hΦ hS hA hp).mp h, fun h ↦
      ⟨h.1, (rel_iff hI hB hΦ hS hA h.1).mpr h⟩⟩
  refine ⟨⟨ν, hν, hn, fun A hA ↦ key hA ▸ shift_generic hI hB hΦ hS hA, fun A hA ↦ ?_⟩,
    fun A hA ↦ key hA⟩
  rw [key hA, key (shift_generic hI hB hΦ hS hA)]
  exact shift_shift hI hB hΦ hS hA

end TopologyByExample.Forcing.DiamondModels
