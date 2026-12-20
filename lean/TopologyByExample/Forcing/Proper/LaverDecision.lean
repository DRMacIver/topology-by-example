/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Selector
public import TopologyByExample.Forcing.Proper.Laver
import all TopologyByExample.Forcing.Proper.Laver
import Mathlib.Data.Set.Finite.Range

/-!
# Pure decision for finite-valued names in Laver forcing

A condition forcing membership in a checked finite set has an extension
with unchanged stem forcing equality to one particular member. The argument
applies in every transitive model, using definability and density of the
atomic forcing relation.

The combinatorial form uses finitely many internal sets of conditions whose
union is predense below the original tree. Joining subtrees along immediate
successors and pruning nodes show that one of the sets is predense below
a pure extension, without requiring the sets to be disjoint or open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-! ## Joining Laver trees along immediate successors -/

section Tree

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem laver_child_prefix {t u v : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega)
    (hu : ∃ k ∈ ZFSet.omega, u = snoc t k) (hv : v ∈ finSeqs ZFSet.omega)
    (hc : v ⊆ u ∨ u ⊆ v) : v ⊆ t ∨ u ⊆ v := by
  obtain ⟨k, hk, rfl⟩ := hu
  rcases hc with h | h
  · rcases (subset_snoc_iff hv ht hk).mp h with rfl | h'
    · exact .inr fun _ a ↦ a
    exact .inl h'
  exact .inr h

private theorem laver_child_unique {t u v w : ZFSet.{u}}
    (hu : ∃ k ∈ ZFSet.omega, u = snoc t k) (hv : ∃ k ∈ ZFSet.omega, v = snoc t k)
    (hw : w ∈ finSeqs ZFSet.omega) (huw : u ⊆ w) (hvw : v ⊆ w) : u = v := by
  obtain ⟨k, -, rfl⟩ := hu
  obtain ⟨l, -, rfl⟩ := hv
  have he : k = l := (finSeqs_isFunction hw).2 (dom t) k l
    (huw (mem_snoc.mpr (.inl rfl))) (hvw (mem_snoc.mpr (.inl rfl)))
  rw [he]

/-- Join the trees chosen at an unbounded set of immediate successors of a node.
Every stronger condition is compatible with one of the chosen trees. -/
theorem laver_join_succ {T t I F : ZFSet.{u}} (hT : IsLaverTree M T) (ht : t ∈ T)
    (hI : ∀ u ∈ I, ∃ k ∈ ZFSet.omega, u = snoc t k)
    (hi : ∀ N ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, N ∈ k ∧ snoc t k ∈ I)
    (hF : F ∈ M) (hf : ZFSet.IsFunc I (laverP M) F)
    (hw : ∀ u ∈ I, (laverPoset M).Le (apply F u) T ∧ IsLaverStem (apply F u) u) :
    (laverPoset M).Le (ZFSet.sUnion (ran F)) T ∧
      IsLaverStem (ZFSet.sUnion (ran F)) t ∧
      ∀ R, (laverPoset M).Le R (ZFSet.sUnion (ran F)) →
        ∃ u ∈ I, (laverPoset M).Compat R (apply F u) := by
  let S := ZFSet.sUnion (ran F)
  have ht' := hT.2.1 ht
  have hmem (v) : v ∈ S ↔ ∃ u ∈ I, v ∈ apply F u := by
    unfold S
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨B, hb, hv⟩
      obtain ⟨u, hu⟩ := mem_ran.mp hb
      exact ⟨u, (ZFSet.pair_mem_prod.mp (hf.1 hu)).1,
        (apply_eq_of_mem (isFunction_of_isFunc hf) hu).symm ▸ hv⟩
    rintro ⟨u, hu, hv⟩
    exact ⟨_, mem_ran.mpr ⟨u, pair_apply_mem (isFunction_of_isFunc hf)
      ((dom_eq_of_isFunc hf).symm ▸ hu)⟩, hv⟩
  have htree (u) (hu : u ∈ I) := (laverPoset_le_iff.mp (hw u hu).1).1
  have hsub : S ⊆ T := by
    intro v hv
    obtain ⟨u, hu, hvu⟩ := (hmem v).mp hv
    exact (laverPoset_le_iff.mp (hw u hu).1).2.2 hvu
  have hchild (u) (hu : u ∈ I) : t ⊆ u := by
    obtain ⟨k, -, rfl⟩ := hI u hu
    exact subset_snoc t k
  have hbranch (u) (hu : u ∈ I) (v) (hv : v ∈ apply F u) : v ⊆ t ∨ u ⊆ v :=
    laver_child_prefix ht' (hI u hu) ((htree u hu).2.1 hv) ((hw u hu).2.2.1 v hv)
  have hstem : IsLaverStem S t := by
    refine ⟨?_, fun v hv ↦ ?_, fun v hv htv N hN ↦ ?_⟩
    · obtain ⟨k, -, -, hk⟩ := hi ∅ ZFSet.omega_zero
      exact (hmem _).mpr ⟨_, hk, (htree _ hk).prefix_mem (hw _ hk).2.1 ht' (subset_snoc t k)⟩
    · obtain ⟨u, hu, hvu⟩ := (hmem v).mp hv
      exact (hbranch u hu v hvu).imp_right fun huv _ hx ↦ huv (hchild u hu hx)
    by_cases he : v = t
    · subst v
      obtain ⟨k, hk, hNk, hki⟩ := hi N hN
      exact ⟨k, hk, hNk, (hmem _).mpr ⟨_, hki, (hw _ hki).2.1⟩⟩
    obtain ⟨u, hu, hvu⟩ := (hmem v).mp hv
    have huv := (hbranch u hu v hvu).resolve_left fun hvt ↦
      he (ZFSet.ext fun _ ↦ ⟨fun h ↦ hvt h, fun h ↦ htv h⟩)
    obtain ⟨k, hk, hNk, hkv⟩ := (hw u hu).2.2.2 v hvu huv N hN
    exact ⟨k, hk, hNk, (hmem _).mpr ⟨_, hu, hkv⟩⟩
  have hS : IsLaverTree M S := by
    refine ⟨TransitiveModel.sUnion_mem (ran_mem hF), fun _ h ↦ hT.2.1 (hsub h),
      fun v hv m hm ↦ ?_, t, hstem⟩
    obtain ⟨u, hu, hvu⟩ := (hmem _).mp hv
    exact (hmem _).mpr ⟨_, hu, (htree u hu).2.2.1 v hvu m hm⟩
  refine ⟨laverPoset_le_iff.mpr ⟨hS, hT, hsub⟩, hstem, fun R hr ↦ ?_⟩
  obtain ⟨hR, -, hRS⟩ := laverPoset_le_iff.mp hr
  obtain ⟨r, hr'⟩ := hR.2.2.2
  have htr := hr'.subset_of_tree_subset hS.2.1 hRS hstem
  obtain ⟨k, hk, -, hv⟩ := hr'.2.2 r hr'.1 (fun _ hx ↦ hx) ∅ ZFSet.omega_zero
  let v := snoc r k
  have hvt : ¬ v ⊆ t := by
    intro h
    have hd : dom r ∈ dom r :=
      mem_dom.mpr ⟨k, htr (h (mem_snoc.mpr (.inl rfl)))⟩
    exact ZFSet.mem_irrefl _ hd
  obtain ⟨u, hu, hvu⟩ := (hmem v).mp (hRS hv)
  have huv := (hbranch u hu v hvu).resolve_left hvt
  have hV := (isLaverTree_laverSubtree hR hr' hv (subset_snoc r k)).1
  refine ⟨u, hu, laverSubtree R v, mem_laverP.mpr hV,
    laverPoset_le_iff.mpr ⟨hV, hR, laverSubtree_subset _ _⟩,
    laverPoset_le_iff.mpr ⟨hV, htree _ hu, ?_⟩⟩
  intro w h
  obtain ⟨hwR, hwv | hvw⟩ := ZFSet.mem_sep.mp h
  · exact (htree _ hu).prefix_mem hvu (hR.2.1 hwR) hwv
  obtain ⟨z, hz, hwz⟩ := (hmem w).mp (hRS hwR)
  have hzw := (hbranch z hz w hwz).resolve_left fun hwt ↦ hvt fun _ h' ↦ hwt (hvw h')
  have he := laver_child_unique (hI z hz) (hI u hu) (hR.2.1 hwR)
    hzw (fun _ h' ↦ hvw (huv h'))
  exact he ▸ hwz

end Tree

/-! ## Definability and propagation of colours -/

section Color

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Predensity of a fixed set below a variable condition is definable. -/
theorem definable1_isPredenseBelow (P : ForcingPoset M) {D : ZFSet.{u}} (hD : D ∈ M) :
    Definable1 M (IsPredenseBelow P D) := by
  have ht := TransitiveModel.trans (M := M)
  refine (Delta0Pred.ball_const ht P.P_mem
    ((P.delta0_le 0 1).imp
      (Delta0Pred.bex_const ht hD (P.delta0_compat 1 0)))).toDefinable.of_iff fun ρ _ ↦ ?_
  exact ⟨fun h r hr ↦ h r hr.mem_left hr, fun h r _ hr ↦ h r hr⟩

/-- Definability of the relation saying that a condition below a fixed
Laver tree has the indicated stem. -/
theorem definable2_laver_le_stem {T : ZFSet.{u}} (hT : IsLaverTree M T) :
    Definable2 M (fun t S ↦ (laverPoset M).Le S T ∧ IsLaverStem S t) := by
  have hw : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hl : DefinablePred M (fun ρ ↦ (laverPoset M).Le (ρ 1) T) :=
    (((laverPoset M).delta0_le 2 0).spec hT.1).toDefinable
  have hs := ((pureDelta0_isLaverStem.{u} 2 1 0).toDefinablePred (M := M)
    |>.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hw
  refine (hl.and hs).of_iff fun ρ _ ↦ and_congr_right fun h ↦ ?_
  exact isLaverStem_iff_pureDelta0 (s := ρ 0) (laverPoset_le_iff.mp h).1.2.1

/-- A node has colour D if a condition below T with that stem can make
D predense. A node may have several colours. -/
@[expose] def LaverHasColor (M : Set ZFSet.{u}) [TransitiveModel M] (T D t : ZFSet.{u}) : Prop :=
  ∃ S, (laverPoset M).Le S T ∧ IsLaverStem S t ∧ IsPredenseBelow (laverPoset M) D S

variable {T D t : ZFSet.{u}}

private theorem definable2_color_witness (hT : IsLaverTree M T) (hD : D ∈ M) :
    Definable2 M (fun t S ↦ (laverPoset M).Le S T ∧ IsLaverStem S t ∧
      IsPredenseBelow (laverPoset M) D S) := by
  refine ((definable2_laver_le_stem hT).and
    ((definable1_isPredenseBelow (laverPoset M) hD).reindex fun _ ↦ 1)).of_iff fun _ _ ↦ ?_
  exact and_assoc

/-- Having a given colour is definable inside the ground model. -/
theorem definable1_laverHasColor (hT : IsLaverTree M T) (hD : D ∈ M) :
    Definable1 M (LaverHasColor M T D) := by
  refine (DefinablePred.ex ((definable2_color_witness hT hD).reindex
    (fun | 0 => 1 | _ => 0))).of_iff fun _ _ ↦ ?_
  exact ⟨fun ⟨S, _, h⟩ ↦ ⟨S, h⟩, fun ⟨S, h, h'⟩ ↦
    ⟨S, (laverPoset_le_iff.mp h).1.1, h, h'⟩⟩

private theorem definable1_laver_child (hT : IsLaverTree M T) (ht : t ∈ T) :
    Definable1 M (fun u ↦ ∃ k ∈ ZFSet.omega, u = snoc t k) := by
  have hw : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have ht' := TransitiveModel.trans hT.1 ht
  have h := (PureDelta0.bex 1 (pureDelta0_isSnoc 2 3 0 1)).toDefinable1 (M := M)
    [ZFSet.omega, t] (fun z hz ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
  refine h.of_iff fun ρ _ ↦ exists_congr fun k ↦ and_congr_right fun _ ↦ ?_
  exact isSnoc_iff_pureDelta0 (u := ρ 0) (k := k) (hT.2.1 ht)

/-- Colours propagate from unboundedly many immediate successors to the node. -/
theorem LaverHasColor.of_succ (hT : IsLaverTree M T) (hD : D ∈ M) (ht : t ∈ T)
    (hi : ∀ N ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, N ∈ k ∧ snoc t k ∈ T ∧
      LaverHasColor M T D (snoc t k)) : LaverHasColor M T D t := by
  let I := ZFSet.sep (fun u ↦ (∃ k ∈ ZFSet.omega, u = snoc t k) ∧ LaverHasColor M T D u) T
  have hI : I ∈ M :=
    TransitiveModel.sep_mem_of_definable
      (((definable1_laver_child hT ht).and (definable1_laverHasColor hT hD)).of_iff
        fun _ _ ↦ Iff.rfl) hT.1
  obtain ⟨F, hF, hf, hw⟩ := exists_selector_of_definable hI laverP_mem
    (definable2_color_witness hT hD) fun u hu ↦ by
      obtain ⟨S, hS, hw⟩ := (ZFSet.mem_sep.mp hu).2.2
      exact ⟨S, hS.mem_left, hS, hw⟩
  obtain ⟨hle, hs, hc⟩ := laver_join_succ hT ht
    (fun _ hu ↦ (ZFSet.mem_sep.mp hu).2.1) (fun N hN ↦ by
      obtain ⟨k, hk, hNk, ht', hg⟩ := hi N hN
      exact ⟨k, hk, hNk, ZFSet.mem_sep.mpr ⟨ht', ⟨k, hk, rfl⟩, hg⟩⟩)
    hF hf (fun u hu ↦ ⟨(hw u hu).1, (hw u hu).2.1⟩)
  refine ⟨_, hle, hs, fun R hr ↦ ?_⟩
  obtain ⟨u, hu, W, -, hWR, hWu⟩ := hc R hr
  obtain ⟨a, ha, V, hv, hVW, hVa⟩ := (hw u hu).2.2 W hWu
  exact ⟨a, ha, V, hv, hVW.trans hWR, hVa⟩

end Color

/-! ## Pruning the uncoloured nodes -/

section Predense

variable {M : Set ZFSet.{u}} [TransitiveModel M] {T s : ZFSet.{u}}

/-- Prune a Laver tree to a class of nodes containing the stem and with infinitely
many immediate successors at every retained node extending the stem. -/
theorem laver_prune (hT : IsLaverTree M T) (hs : IsLaverStem T s)
    {P : ZFSet.{u} → Prop} (hP : Definable1 M P) (hps : P s)
    (hp : ∀ t ∈ T, s ⊆ t → P t → ∀ N ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega,
      N ∈ k ∧ snoc t k ∈ T ∧ P (snoc t k)) :
    ∃ S, (laverPoset M).Le S T ∧ IsLaverStem S s ∧ ∀ v ∈ S, s ⊆ v → P v := by
  let S := ZFSet.sep (fun v ↦ ∀ u ∈ T, s ⊆ u → u ⊆ v → P u) T
  have hSM : S ∈ M := by
    have ht := TransitiveModel.trans (M := M)
    have h₁ : DefinablePred M (fun ρ ↦ s ⊆ ρ 0) :=
      ((Delta0Pred.subset ht TransitiveModel.nonempty 0 1).spec (ht hT.1 hs.1)).toDefinable
    have h₂ : DefinablePred M (fun ρ ↦ ρ 0 ⊆ ρ 1) :=
      (Delta0Pred.subset ht TransitiveModel.nonempty 0 1).toDefinable
    exact TransitiveModel.sep_mem_of_definable
      ((DefinablePred.ball_const ht hT.1 (h₁.imp (h₂.imp hP))).of_iff fun _ _ ↦ Iff.rfl) hT.1
  have hall (v) (hv : v ∈ S) (hsv : s ⊆ v) : P v :=
    (ZFSet.mem_sep.mp hv).2 v (ZFSet.mem_sep.mp hv).1 hsv (fun _ h ↦ h)
  have hS : IsLaverStem S s := by
    refine ⟨ZFSet.mem_sep.mpr ⟨hs.1, ?_⟩, fun _ hv ↦ hs.2.1 _ (ZFSet.mem_sep.mp hv).1,
      fun v hv hsv N hN ↦ ?_⟩
    · intro u _ hsu hus
      exact (show s = u from ZFSet.ext fun _ ↦ ⟨fun h ↦ hsu h, fun h ↦ hus h⟩) ▸ hps
    obtain ⟨hvT, hv'⟩ := ZFSet.mem_sep.mp hv
    obtain ⟨k, hk, hNk, hw, hpw⟩ := hp v hvT hsv (hall v hv hsv) N hN
    refine ⟨k, hk, hNk, ZFSet.mem_sep.mpr ⟨hw, fun u hu hsu huw ↦ ?_⟩⟩
    rcases (subset_snoc_iff (hT.2.1 hu) (hT.2.1 hvT) hk).mp huw with rfl | huv
    · exact hpw
    exact hv' _ hu hsu huv
  refine ⟨S, laverPoset_le_iff.mpr ⟨?_, hT, ZFSet.sep_subset⟩, hS, hall⟩
  refine ⟨hSM, fun _ hv ↦ hT.2.1 (ZFSet.mem_sep.mp hv).1, fun v hv m hm ↦ ?_, s, hS⟩
  obtain ⟨hvT, hv'⟩ := ZFSet.mem_sep.mp hv
  exact ZFSet.mem_sep.mpr ⟨hT.2.2.1 v hvT m hm,
    fun u hu hsu hub ↦ hv' u hu hsu (fun _ hx ↦ ZFSet.sep_subset (hub hx))⟩

variable {ι : Type*} [Finite ι]

private theorem definable1_no_color (hT : IsLaverTree M T) {D : ι → ZFSet.{u}}
    (hD : ∀ i, D i ∈ M) :
    Definable1 M (fun t ↦ ∀ i, ¬ LaverHasColor M T (D i) t) := by
  suffices ∀ A : Set ι, A.Finite →
      Definable1 M (fun t ↦ ∀ i ∈ A, ¬ LaverHasColor M T (D i) t) by
    simpa only [Set.mem_univ, forall_const] using this Set.univ Set.finite_univ
  intro A hA
  induction A, hA using Set.Finite.induction_on with
  | empty => exact (DefinablePred.top TransitiveModel.nonempty).of_iff fun _ _ ↦
      ⟨fun _ i hi ↦ (Set.notMem_empty i hi).elim, fun _ ↦ trivial⟩
  | @insert i A _ _ ih =>
    exact ((definable1_laverHasColor hT (hD i)).not.and ih).of_iff fun _ _ ↦
      by simp only [Set.forall_mem_insert]

private theorem no_color_succ (hT : IsLaverTree M T) (hs : IsLaverStem T s)
    {D : ι → ZFSet.{u}} (hD : ∀ i, D i ∈ M) (t) (ht : t ∈ T) (hst : s ⊆ t)
    (hb : ∀ i, ¬ LaverHasColor M T (D i) t) (N) (hN : N ∈ ZFSet.omega) :
    ∃ k ∈ ZFSet.omega, N ∈ k ∧ snoc t k ∈ T ∧
      ∀ i, ¬ LaverHasColor M T (D i) (snoc t k) := by
  have h (A : Set ι) (ha : A.Finite) :
      ∃ B ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, B ∈ k → snoc t k ∈ T →
        ∀ i ∈ A, ¬ LaverHasColor M T (D i) (snoc t k) := by
    induction A, ha using Set.Finite.induction_on with
    | empty => exact ⟨∅, ZFSet.omega_zero, fun _ _ _ _ i hi ↦ (Set.notMem_empty i hi).elim⟩
    | @insert i A _ _ ih =>
      obtain ⟨B, hB, hb'⟩ := ih
      have hn := mt (LaverHasColor.of_succ hT (hD i) ht) (hb i)
      push Not at hn
      obtain ⟨C, hC, hc⟩ := hn
      refine ⟨B ∪ C, union_mem_of_isOrdinal isOrdinal_omega hB hC,
        fun k hk hbc hu j hj ↦ ?_⟩
      obtain ⟨hbk, hck⟩ := mem_of_union_mem_omega hB hC hk hbc
      rcases hj with rfl | hj
      · exact hc k hk hck hu
      exact hb' k hk hbk hu j hj
  obtain ⟨B, hB, hb'⟩ := h Set.univ Set.finite_univ
  obtain ⟨k, hk, hnb, hu⟩ := hs.2.2 t ht hst (N ∪ B)
    (union_mem_of_isOrdinal isOrdinal_omega hN hB)
  obtain ⟨hnk, hbk⟩ := mem_of_union_mem_omega hN hB hk hnb
  exact ⟨k, hk, hnk, hu, fun i ↦ hb' k hk hbk hu i trivial⟩

/-- If finitely many internal classes together are predense below T,
one is already predense below a pure extension of T. -/
theorem laver_pure_predense (hT : IsLaverTree M T) (hs : IsLaverStem T s)
    (D : ι → ZFSet.{u}) (hD : ∀ i, D i ∈ M)
    (hd : ∀ R, (laverPoset M).Le R T → ∃ i, ∃ a ∈ D i, (laverPoset M).Compat R a) :
    ∃ S, (laverPoset M).Le S T ∧ IsLaverStem S s ∧
      ∃ i, IsPredenseBelow (laverPoset M) (D i) S := by
  suffices ∃ i, LaverHasColor M T (D i) s by
    obtain ⟨i, S, hS, hs', h⟩ := this
    exact ⟨S, hS, hs', i, h⟩
  by_contra! hb
  obtain ⟨R, hr, hr', hbad⟩ := laver_prune hT hs (definable1_no_color hT hD) hb
    (no_color_succ hT hs hD)
  obtain ⟨i, a, ha, W, -, hWR, hWa⟩ := hd R hr
  obtain ⟨hW, hR, hsub⟩ := laverPoset_le_iff.mp hWR
  obtain ⟨w, hw⟩ := hW.2.2.2
  exact hbad w (hsub hw.1) (hw.subset_of_tree_subset hR.2.1 hsub hr') i
    ⟨W, hWR.trans hr, hw, fun _ hv ↦ ⟨a, ha, .of_le (hv.trans hWa)⟩⟩

end Predense

/-! ## Deciding a finite-valued name -/

variable {M : Set ZFSet.{u}} [TransitiveModel M] {T s : ZFSet.{u}}

omit [TransitiveModel M] in
/-- An internally finite set is finite externally. -/
theorem IsFiniteIn.finite {A : ZFSet.{u}} (ha : IsFiniteIn M A) : A.toSet.Finite := by
  obtain ⟨n, f, -, hf⟩ := ha
  let g (i : Fin n) := apply f (zfNat i)
  refine (Set.finite_range g).subset fun x hx ↦ ?_
  obtain ⟨i, hi, hix⟩ := hf.2.2 x hx
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
  exact ⟨⟨m, zfNat_mem_iff.mp hi⟩, apply_eq_of_mem (isFunction_of_isFunc hf.2.1) hix⟩

/-- Pure decision for any finite list of definable downward closed predicates
satisfying the density lemma, if their disjunction holds densely below the tree. -/
theorem laver_pure_alternative (hT : IsLaverTree M T) (hs : IsLaverStem T s)
    {ι : Type*} [Finite ι] (P : ι → ZFSet.{u} → Prop) (hp : ∀ i, Definable1 M (P i))
    (hm : ∀ i p q, (laverPoset M).Le q p → P i p → P i q)
    (hc : ∀ i p, p ∈ laverP M →
      (∀ q, (laverPoset M).Le q p → ∃ r, (laverPoset M).Le r q ∧ P i r) → P i p)
    (hd : ∀ q, (laverPoset M).Le q T → ∃ r, (laverPoset M).Le r q ∧ ∃ i, P i r) :
    ∃ S, (laverPoset M).Le S T ∧ IsLaverStem S s ∧ ∃ i, P i S := by
  let D (i) := ZFSet.sep (P i) (laverP M)
  have hD (i) : D i ∈ M := TransitiveModel.sep_mem_of_definable (hp i) laverP_mem
  obtain ⟨S, hS, hs', i, hi⟩ := laver_pure_predense hT hs D hD fun q hq ↦ by
    obtain ⟨r, hr, i, hir⟩ := hd q hq
    exact ⟨i, r, ZFSet.mem_sep.mpr ⟨hr.mem_left, hir⟩, (ForcingPoset.Compat.of_le hr).symm⟩
  refine ⟨S, hS, hs', i, hc i S hS.mem_left fun q hq ↦ ?_⟩
  obtain ⟨a, ha, r, -, hrq, hra⟩ := hi q hq
  exact ⟨r, hrq, hm i a r hra (ZFSet.mem_sep.mp ha).2⟩

/-- **Laver pure decision.** A name forced into a ground-model finite set
can be decided without extending the stem. -/
theorem laver_pure_decision (hT : IsLaverTree M T) (hs : IsLaverStem T s)
    {τ A : ZFSet.{u}} (hτ : τ ∈ M) (hA : A ∈ M) (ha : IsFiniteIn M A)
    (h : ForcesMem (laverPoset M) T τ (check (laverPoset M).one A)) :
    ∃ S, (laverPoset M).Le S T ∧ IsLaverStem S s ∧
      ∃ x ∈ A, ForcesEq (laverPoset M) S τ (check (laverPoset M).one x) := by
  let P := laverPoset M
  let Q (x : A.toSet) (R) := ForcesEq P R τ (check P.one x.val)
  have hQ (x) : Definable1 M (Q x) := by
    have hx := check_mem P.one_mem (TransitiveModel.trans hA x.property)
    exact (((definable3_forcesEq P).reindex (fun | 0 => 2 | 1 => 0 | _ => 1)).spec hτ).spec hx
  have hd (q) (hq : P.Le q T) : ∃ r, P.Le r q ∧ ∃ x, Q x r := by
    obtain ⟨r, -, hr, ρ, p, he, -, -, hf⟩ := h.2 q hq.mem_left hq
    obtain ⟨x, hx, he⟩ := mem_check.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨r, hr, ⟨x, hx⟩, hf⟩
  have : Finite A.toSet := ha.finite
  obtain ⟨S, hS, hs', x, hx⟩ := laver_pure_alternative hT hs Q hQ
    (fun _ _ _ hqp hf ↦ ForcesEq.mono hf hqp)
    (fun _ _ hp h' ↦ ForcesEq.of_dense hp fun q _ hq ↦ by
      obtain ⟨r, hr, hf⟩ := h' q hq
      exact ⟨r, hr.mem_left, hr, hf⟩) hd
  exact ⟨S, hS, hs', x.val, x.property, hx⟩

end TopologyByExample.Forcing
