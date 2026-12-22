/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Ground
public import TopologyByExample.Forcing.PartitionTight.OneStep
public import TopologyByExample.Forcing.LaverHitting.SuccessorOrder
import all TopologyByExample.Forcing.SouslinFree.Countable.Family
import all TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.CanjarIteration.Definable
import all TopologyByExample.Forcing.PartitionTight.Cover
import TopologyByExample.Forcing.PartitionTight.Limit
import TopologyByExample.Forcing.PartitionTight.Successor
import TopologyByExample.Forcing.PartitionTight.Switch
import TopologyByExample.Forcing.PartitionTight.Force
import TopologyByExample.Forcing.ProperPreservation.Decided
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.TreePoset.Promise

/-!
# Iterations which preserve lines

A countable support iteration of proper posets has the one-step preservation property for lines if
all its iterands have this property. If moreover the ground model has a covering line for each
suitable submodel, then each point of the Cantor space in the generic extension belongs to a member
of the given family of closed sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit CreatureQSet Encodable PartitionForcing
open LaverHitting.Successor (stage)
open ProperIteration (prod_mem_submodel)

variable {M : CTM.{u}} {κ α C Ω B X : ZFSet.{u}} {S : CSIterSpec M κ}

/-- **Preservation in iterations.** A countable support iteration of proper posets with the
one-step preservation property for lines has this property. -/
theorem preservesLines_iterate (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hne : ∃ b, b ∈ Ω)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K),
      PreservesLines (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) C Ω B X)
    (hα : α ∈ insert κ κ) : PreservesLines M.carrier (P S hα) C Ω B X := by
  intro θ N ℓ A hpow hP hL hC hΩ hB hX hℓ hF p hpN hp T hT w₀ hpos hmeet
  have hm := A.model
  have h0 := ProperPreservation.zero_mem_stages S
  have h0α : (∅ : ZFSet.{u}) ⊆ α := ZFSet.empty_subset _
  have E : Ctx S hα C Ω θ N := ⟨A, hproper, hpow, hP, hL, hC, hΩ, hne⟩
  have h0N : (∅ : ZFSet.{u}) ∈ N :=
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 A.nonempty
  have E0 := E.stage h0 h0α h0N
  have h1 : (∅ : ZFSet.{u}) ∈ (P S h0).P := (P S h0).one_mem_P
  have hgen : IsNGenericIn M.carrier (P S h0) N ∅ := by
    refine ⟨h1, fun D _ hsub hden v hv ↦ ?_⟩
    obtain ⟨d, hd, -⟩ := hden ∅ h1
    obtain rfl := stage_zero (hsub hd)
    obtain rfl := stage_zero hv.mem_left
    exact ⟨∅, ZFSet.mem_inter.mpr ⟨hd, h0N⟩, ∅, h1, .refl h1, .refl h1⟩
  have hO : lineRel C ℓ ∈ M.carrier := lineRel_mem hℓ.arith
  -- Stage zero adds no trees.
  have hFP : FastP S h0 (lineRel C ℓ) (tabs S h0 C Ω N) ∅ ∅ := by
    refine (fastP_iff (hk := h0) (fun _ h ↦ h) h1).mpr fun U hU v hv ↦ ?_
    obtain ⟨hUN, hU⟩ := ZFSet.mem_sep.mp hU
    obtain ⟨K, hK, hvK⟩ := exists_generic M (P S h0) hv.mem_left
    have hK0 {x : ZFSet.{u}} : x ∈ K ↔ x = ∅ :=
      ⟨fun hx ↦ stage_zero (hK.subset hx), fun hx ↦ hx ▸ hK.one_mem⟩
    have hnn := A.nonempty
    have h2 : encode '' genTree K U ∈ reals N :=
      ar_iff.mp (A.ar (R := fun x ↦ ZFSet.pair ∅ x ∈ U) (by bdef hnn) fun w ↦ by
        change _ ↔ ∃ r ∈ K, _
        simp only [hK0, exists_eq_left])
    obtain ⟨w, -, h3⟩ := hF _ h2 (hU.positive E.stepSet_mem (E.trans hUN) hK)
    have h4 : genTree K U = treeAt (quot S h0 ∅ K) (P S h0).le U (P S h0).one := by
      ext w
      constructor
      · rintro ⟨r, hr, h⟩
        obtain rfl := hK0.mp hr
        exact ⟨∅, mem_quot.mpr ⟨h1, (res_self h1).symm ▸ hr⟩, (P S h0).le_one ∅ h1, h⟩
      · rintro ⟨r, hr, -, h⟩
        exact ⟨r, hK0.mpr (stage_zero (mem_quot.mp hr).1), h⟩
    rw [h4] at h3
    obtain ⟨u, -, huv, h5⟩ := exists_meetP (hk := h0) (fun _ h ↦ h) hO (E.trans hUN) h1 hK h3 hvK
    exact ⟨u, huv, w, h5⟩
  obtain ⟨r, hr, hkeep⟩ := extendsAt_of_succ S hlim
    (fun γ hγ ih ↦ extendsAt_succ hγ (ZFSet.mem_insert_of_mem _ (hlim γ hγ)) (hrow γ hγ) ih) hα h0 E
    hB hX hℓ h0α h0N hgen (fun K hK _ ↦ E0.fast h0 (fun _ h ↦ h) h0N hO hgen hFP hK hK.one_mem)
    hpN hp hT hpos
  have hz (x : ZFSet.{u}) : restrict x ∅ = ∅ :=
    ZFSet.ext fun z ↦ ⟨fun hz ↦ by
      obtain ⟨-, δ, hδ, -⟩ := mem_restrict.mp hz
      exact (ZFSet.notMem_empty _ hδ).elim, fun hz ↦ (ZFSet.notMem_empty _ hz).elim⟩
  have hrp : (P S hα).Le r p := hr.2.2 r hr.2.1.1 (.refl hr.2.1.1) (by
    rw [hz]
    exact (P S hα).le_one r hr.2.1.1)
  refine ⟨r, hrp, hr.2.1, fun G hG hrG ↦ ?_⟩
  obtain ⟨h2, h3⟩ := hkeep G hG hrG
  have hq : quot S hα ∅ G = (P S hα).P := by
    ext x
    rw [mem_quot, hz]
    exact and_iff_left hG.one_mem
  refine ⟨h2, fun l ↦ ?_⟩
  obtain ⟨w, ⟨x, hx, -, hw⟩, h4⟩ := h3 (hG.upward hrG hp hrp) (by rwa [hq]) l
  obtain ⟨hx, hxG⟩ := mem_quot.mp hx
  exact ⟨w, ⟨x, res_self hx ▸ hxG, hw⟩, h4⟩

/-! ### Points in the extension -/

/-- The bits of strings with value `b`. -/
private def bitRel (b : Bool) : ZFSet.{u} :=
  nodeRel fun v w ↦ ∃ (i : ℕ) (t : Str), v = [i] ∧ encode t = encode w ∧ t[i]? = some b

/-- The set `r` codes a point which belongs to no member of the family. -/
private def Missed (Ω C T F r : ZFSet.{u}) : Prop :=
  ∀ b ∈ Ω, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair b n ∉ C ∧ ZFSet.pair n n ∈
    nodeRel (fun v w ↦ v = w ∧ ∃ t : Str, encode t = encode w) ∧
      ∀ i ∈ ZFSet.omega.{u}, (ZFSet.pair i n ∈ T → i ∈ r) ∧ (ZFSet.pair i n ∈ F → i ∉ r)

/-- The formula describes points outside all members of the family. -/
private theorem missed_iff {r : ZFSet.{u}} {x : ℕ → Bool} (hx : ∀ i, nd [i] ∈ r ↔ x i = true) :
    Missed Ω C (bitRel true) (bitRel false) r ↔ ∀ b ∈ Ω, ¬ InBody (sec C b) x := by
  refine forall₂_congr fun b _ ↦ ?_
  have hx' {i : ℕ} {w : Node} : ((ZFSet.pair (nd [i]) (nd w) ∈ bitRel true → nd [i] ∈ r) ∧
      (ZFSet.pair (nd [i]) (nd w) ∈ bitRel false → nd [i] ∉ r)) ↔
      ∀ (t : Str) (c : Bool), encode t = encode w → t[i]? = some c → c = x i := by
    simp only [bitRel, mem_nodeRel, hx]
    constructor
    · rintro ⟨h1, h2⟩ t c ht hc
      cases c
      · simpa using (h2 ⟨i, t, rfl, ht, hc⟩)
      · exact (h1 ⟨i, t, rfl, ht, hc⟩).symm
    · intro h
      constructor
      · rintro ⟨j, t, he, ht, hc⟩
        obtain rfl := List.singleton_inj.mp he
        exact (h t _ ht hc).symm
      · rintro ⟨j, t, he, ht, hc⟩
        obtain rfl := List.singleton_inj.mp he
        simp [← h t _ ht hc]
  constructor
  · intro h hb
    obtain ⟨n, hn, hC, hw, h⟩ := h
    obtain ⟨w, rfl⟩ := exists_node.mp ⟨n, hn, rfl⟩
    obtain ⟨-, t, ht⟩ := mem_nodeRel.mp hw
    refine hC ?_
    have h1 : t = seg x t.length := by
      refine List.ext_getElem? fun i ↦ ?_
      rcases lt_or_ge i t.length with hi | hi
      · have := hx'.mp (h (nd [i]) (nd_mem_omega _)) t _ ht (List.getElem?_eq_getElem hi)
        rw [List.getElem?_eq_getElem hi, this]
        simp [seg, hi]
      · rw [List.getElem?_eq_none hi, List.getElem?_eq_none (by simpa using hi)]
    have h2 : ZFSet.pair b (zfNat (encode (seg x t.length))) ∈ C := hb t.length
    rwa [← h1, ht] at h2
  · intro h
    obtain ⟨k, hk⟩ := not_forall.mp h
    obtain ⟨w, hw⟩ := exists_encode (encode (seg x k))
    refine ⟨nd w, nd_mem_omega w, ?_, mem_nodeRel.mpr ⟨rfl, _, hw.symm⟩, forall_node.mpr fun v ↦ ?_⟩
    · exact fun h ↦ hk (by change ZFSet.pair b (zfNat _) ∈ C; rwa [← hw])
    by_cases hv : ∃ i, v = [i]
    · obtain ⟨i, rfl⟩ := hv
      refine hx'.mpr fun t c ht hc ↦ ?_
      obtain rfl : t = seg x k := encode_injective (ht.trans hw)
      obtain ⟨hi, rfl⟩ := List.getElem?_eq_some_iff.mp hc
      simp [seg]
    · refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩ <;>
      · obtain ⟨i, -, he, -⟩ := mem_nodeRel.mp h
        exact (hv ⟨i, he⟩).elim

/-- The nodes of a point are arithmetical in the point. -/
private theorem ar_nodesOf_of {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {x : ℕ → Bool}
    (hQ : Ar 𝒩 fun i : ℕ ↦ x i = true) : Ar 𝒩 (· ∈ nodesOf x) := by
  obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ → Prop, Ar 𝒩 Q ∧ ∀ i, x i = true ↔ Q i := ⟨_, hQ, fun _ ↦ Iff.rfl⟩
  have : Ar 𝒩 fun w : Node ↦ ∀ l : ℕ, l ∈ w → (∃ s : ℕ, s ∈ strs l) ∧
      ∀ s : ℕ, s ∈ strs l → ∃ t : Str, encode t = s ∧
        ∀ (i : ℕ) (b : Bool), t[i]? = some b →
          ((b = true → Q i) ∧ (Q i → b = true)) := by
    arith h𝒩 [hQ, primrec_strs]
  refine this.of_iff fun w ↦ forall₂_congr fun l _ ↦ and_congr_right fun _ ↦
    forall₂_congr fun s _ ↦ exists_congr fun t ↦ and_congr_right fun _ ↦
      forall₃_congr fun i b _ ↦ ?_
  rw [← hQ' i]
  exact iff_def.symm

/-- The bits of strings form a set in every model. -/
private theorem bitRel_mem (b : Bool) : bitRel.{u} b ∈ M.carrier := by
  have hA := arithClosed_reals (V := M.carrier)
  exact nodeRel_mem (by arith hA)

open CanjarIteration in
/-- **Points in the extension.** Suppose that the ground model has a covering line for each suitable
submodel. Then in the extension by a countable support iteration of proper posets with the one-step
preservation property for lines, each point belongs to a member of the family. -/
theorem covered_iterate (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hne : ∃ b, b ∈ Ω) (hC : C ∈ M.carrier) (hΩ : Ω ∈ M.carrier) (hX : X ∈ M.carrier)
    (hline : ∀ θ N, Model M.carrier θ N → X ∈ N → ArithModel M.carrier θ N ∧ C ∈ N ∧ Ω ∈ N ∧
      B ∈ N ∧ ∃ ℓ, IsLine M.carrier C Ω B N ℓ ∧ Fast C Ω ℓ (reals N) ∧ ℓ.Covers C Ω)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K),
      PreservesLines (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) C Ω B X)
    (hα : α ∈ insert κ κ) {G : Set ZFSet.{u}} (hG : IsGeneric (P S hα) G) {x : ℕ → Bool}
    (hx : {i | x i = true} ∈ reals (M.extend _ hG).carrier) : ∃ b ∈ Ω, InBody (sec C b) x := by
  by_contra! hno
  have hA := arithClosed_reals (V := (M.extend _ hG).carrier)
  have hx1 : Ar (reals (M.extend _ hG).carrier) (fun i : ℕ ↦ i ∈ {i | x i = true}) := by
    unfold Ar; simpa using hx
  -- A name for the point.
  have hr : natSet.{u} (encode '' {w : Node | ∃ i : ℕ, w = [i] ∧ x i = true}) ∈
      (M.extend _ hG).carrier := by
    obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ → Prop, Ar (reals (M.extend _ hG).carrier) Q ∧
      ∀ i, x i = true ↔ Q i := ⟨_, hx1, fun _ ↦ Iff.rfl⟩
    simp only [hQ']
    have h : Ar (reals (M.extend _ hG).carrier) (fun w : Node ↦ ∃ i : ℕ, w = [i] ∧ Q i) := by
      arith hA [hQ]
    exact (ar_iff (S := {w : Node | ∃ i : ℕ, w = [i] ∧ Q i})).mp h
  obtain ⟨σ, hσ, hσn, hv⟩ := hr
  have hmem (i : ℕ) : nd.{u} [i] ∈ val G σ ↔ x i = true := by
    rw [hv]
    change zfNat _ ∈ _ ↔ _
    rw [zfNat_mem_natSet]
    constructor
    · rintro ⟨w, ⟨j, rfl, hj⟩, he⟩
      obtain rfl := List.singleton_inj.mp (encode_injective he)
      exact hj
    · exact fun h ↦ ⟨[i], ⟨i, rfl, h⟩, rfl⟩
  let Z : ZFSet.{u} := nodeRel fun v w ↦ v = w ∧ ∃ t : Str, encode t = encode w
  have hZ : Z ∈ M.carrier := by
    have hA := arithClosed_reals (V := M.carrier)
    exact nodeRel_mem (by arith hA)
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => σ
    | 1 => check (P S hα).one Ω
    | 2 => check (P S hα).one C
    | 3 => check (P S hα).one (bitRel true)
    | 4 => check (P S hα).one (bitRel false)
    | 5 => check (P S hα).one Z
    | _ => check (P S hα).one ZFSet.omega
  have h1 := (P S hα).one_mem
  let R (ω Z Ω C T F r : ZFSet.{u}) : Prop := ∀ b ∈ Ω, ∃ n ∈ ω, ZFSet.pair b n ∉ C ∧
    ZFSet.pair n n ∈ Z ∧ ∀ i ∈ ω, (ZFSet.pair i n ∈ T → i ∈ r) ∧ (ZFSet.pair i n ∈ F → i ∉ r)
  have hR : PureFormula fun (_ : Set ZFSet.{u}) ρ ↦
      R (ρ 6) (ρ 5) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 0) := by
    unfold R
    pure_terms
  have hρ {K : Set ZFSet.{u}} (hK : IsGeneric (P S hα) K) :
      R ((val K ∘ ρ) 6) ((val K ∘ ρ) 5) ((val K ∘ ρ) 1) ((val K ∘ ρ) 2) ((val K ∘ ρ) 3)
        ((val K ∘ ρ) 4) ((val K ∘ ρ) 0) ↔ Missed Ω C (bitRel true) (bitRel false) (val K σ) := by
    simp only [Function.comp_apply, ρ, val_check hK.one_mem]
    exact Iff.rfl
  obtain ⟨p, hpG, hbad⟩ := RowHitting.exists_forces hG hR (ρ := ρ)
    (by
      rintro (_ | _ | _ | _ | _ | _ | _)
      exacts [hσ, check_mem h1 hΩ, check_mem h1 hC, check_mem h1 (bitRel_mem _),
        check_mem h1 (bitRel_mem _), check_mem h1 hZ, check_mem h1 omega_mem])
    (by
      rintro (_ | _ | _ | _ | _ | _ | _)
      exacts [hσn, isName_check (P S hα).one_mem_P _, isName_check (P S hα).one_mem_P _,
        isName_check (P S hα).one_mem_P _, isName_check (P S hα).one_mem_P _,
        isName_check (P S hα).one_mem_P _, isName_check (P S hα).one_mem_P _])
    ((hρ hG).mpr ((missed_iff hmem).mpr hno))
  have hpP := hG.subset hpG
  -- A submodel which contains the name.
  obtain ⟨θ, N, hm, hN⟩ := TreePoset.exists_model_list (V := M.carrier)
    [X, σ, p, (P S hα).P, (P S hα).le, powersetIn M.carrier (P S hα).P] fun y hy ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
      rcases hy with rfl | rfl | rfl | rfl | rfl | rfl
      exacts [hX, hσ, trans (P S hα).P_mem hpP, (P S hα).P_mem, (P S hα).le_mem,
        powersetIn_mem (P S hα).P_mem]
  simp only [List.forall_mem_cons] at hN
  obtain ⟨hXN, hσN, hpN, hPN, hLN, hpow, -⟩ := hN
  obtain ⟨A, hCN, hΩN, hBN, ℓ, hℓ, hF, hcov⟩ := hline θ N hm hXN
  have hpow := hm.elem.2.2.1 hpow
  have E : Ctx S hα C Ω θ N := ⟨A, hproper, hpow, hPN, hLN, hCN, hΩN, hne⟩
  obtain ⟨w, hw⟩ := exists_meets_univ A.arithClosed hF
  obtain ⟨y, hyp, hgen, hy⟩ := preservesLines_iterate hproper hlim hne hrow hα θ N ℓ A hpow hPN hLN
    hCN hΩN hBN hXN hℓ hF p hpN hpP _ (prod_mem_submodel hm hPN A.omega) w
    (posTable_full (P S hα).le_refl fun _ h ↦ h) fun l ↦ by
      obtain ⟨v, -, h2⟩ := hw l
      exact ⟨v, ⟨p, hpP, (P S hα).le_refl p hpP, ZFSet.pair_mem_prod.mpr ⟨hpP, nd_mem_omega v⟩⟩, h2⟩
  obtain ⟨K, hK, hyK⟩ := exists_generic M (P S hα) hgen.1
  have hfail := (hρ hK).mp (hbad K hK (hK.upward hyK hpP hyp))
  classical
  let z : ℕ → Bool := fun i ↦ decide (nd.{u} [i] ∈ val K σ)
  have hz (i : ℕ) : nd.{u} [i] ∈ val K σ ↔ z i = true := by simp [z]
  have hno' := (missed_iff hz).mp hfail
  have A' := E.extend hK hgen hyK
  have hσK : val K σ ∈ genericSubmodel (P S hα) N K :=
    (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨σ, hσN, hσn, rfl⟩
  have hne' := A'.nonempty
  have h2 : Ar (reals (genericSubmodel (P S hα) N K)) fun w : Node ↦ nd.{u} w ∈ val K σ :=
    A'.ar (R := fun x ↦ x ∈ val K σ) (by bdef hne') fun _ ↦ Iff.rfl
  have h3 := (h2.comp A'.arithClosed (f := fun i : ℕ ↦ ([i] : Node))
    (Primrec.list_cons.comp .id (.const []))).of_iff hz
  obtain ⟨w', -, h4⟩ := (hy K hK hyK).1 _ (ar_iff.mp (ar_nodesOf_of A'.arithClosed h3))
    (positive_nodesOf hno')
  obtain ⟨b, hb, h5⟩ := h4.covered hcov
  exact hno' b hb h5

end TopologyByExample.Forcing.PartitionTight
