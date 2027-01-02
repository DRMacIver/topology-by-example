/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.FormulaBook
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductChain
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductIterand
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SplitIteration
import TopologyByExample.Forcing.Iteration.FiniteSupport.Recursion
import TopologyByExample.Forcing.Logic.Assignments
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Preservation.NiceNames
import TopologyByExample.Forcing.UnseparatedSteps.Linked

/-!
# The open splitting iteration

A finite support iteration follows the rule of `ProductIterand` at each
stage. The stems of the labels are colours in the ground model, so that all segments of the
iteration satisfy the countable chain condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProductModel

open TransitiveModel FSFrame OpenSplit TreePoset CaptureFormula ZFFormula

section

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W R β g r : ZFSet.{u}}

theorem Rule.refl (h : Rule V W β g r) {w : ZFSet.{u}} (hw : w ∈ W) : ZFSet.pair w w ∈ r := by
  obtain ⟨U, hU, d, -, -, -, -, hc⟩ := h.copy
  exact hc.refl hw

theorem Rule.top (h : Rule V W β g r) (h0 : ∅ ∈ W) {w : ZFSet.{u}} (hw : w ∈ W) :
    ZFSet.pair w ∅ ∈ r := by
  obtain ⟨U, hU, d, -, -, h1, -, hc⟩ := h.copy
  exact hc.top h0 h1 hw

theorem Rule.trans (h : Rule V W β g r) {v w z : ZFSet.{u}} (hv : v ∈ W) (hw : w ∈ W) (hz : z ∈ W)
    (h1 : ZFSet.pair v w ∈ r) (h2 : ZFSet.pair w z ∈ r) : ZFSet.pair v z ∈ r := by
  obtain ⟨U, hU, d, -, -, -, -, hc⟩ := h.copy
  exact hc.trans hv hw hz h1 h2

/-- The labels are the same in all models with the same index set. -/
theorem labels_eq {N : Set ZFSet.{u}} [TransitiveModel N] (h : V ⊆ N) :
    labels N R = labels V R := by
  have hs : sepA N = sepA V := finSubsetsIn_eq_of_subset h (prod_mem omega_mem rndBinSeqs_mem)
  rw [labels, labels, finSubsetsIn_eq_of_subset h omega_mem, hs]

end

variable {M : CTM.{u}} {ν R : ZFSet.{u}}

/-- The frame of the iteration: its length is `ν`, and the labels have indices in `R`. -/
def frame (M : CTM.{u}) {ν R : ZFSet.{u}} (hν : ν ∈ M.carrier) (ho : ZFSet.IsOrdinal ν)
    (hR : R ∈ M.carrier) : FSFrame M.carrier :=
  .allPreorders (labels_mem hR) hν ho (ZFSet.mem_insert _ _)

instance (hν : ν ∈ M.carrier) (ho : ZFSet.IsOrdinal ν) (hR : R ∈ M.carrier) :
    (frame M hν ho hR).AllPreorders := ⟨id⟩

/-- The iterands of the stages below `α` follow the rule. -/
def Follows (I : FSFrame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc I.L I.names book) {β : ZFSet.{u}} (hβ : β ∈ I.L) : Prop :=
  ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hβ) K),
    Rule (M.extend _ hK).carrier I.W β (genericSet (I.before hb hbf hβ) K)
      (I.eval (apply book β) (genericSet (I.before hb hbf hβ) K))

section Frame

variable {I : FSFrame M.carrier} {book β : ZFSet.{u}} {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc I.L I.names book}

/-- An iterand which follows the rule is used. -/
theorem Follows.good [I.AllPreorders] {hβ : β ∈ I.L} (h : Follows I hb hbf hβ) :
    I.Good β (I.le book β) (apply book β) := by
  refine AllPreorders.good <| (I.iter_isPreorder_iff hb hbf (ZFSet.mem_insert_of_mem _ hβ)
    (apply_mem_codomain hbf hβ)).2 fun K hK ↦ ?_
  have hr := h K hK
  refine ⟨fun ξ h ↦ hr.refl h, fun ξ h ↦ hr.top I.zero h, fun ξ η ζ h1 h2 ↦ ?_⟩
  obtain ⟨hξ, hη, -⟩ := I.mem_eval.1 h1
  exact hr.trans hξ hη (I.mem_eval.1 h2).2.1 h1 h2

/-- A ground colouring of the stems. -/
def IsColour (M : CTM.{u}) (W k : ZFSet.{u}) : Prop :=
  k ∈ M.carrier ∧ (∀ w ∈ W, apply k (pairFst w) ∈ ZFSet.omega) ∧
    ∀ w ∈ W, ∀ w' ∈ W, apply k (pairFst w) = apply k (pairFst w') → pairFst w = pairFst w'

theorem exists_colour : ∃ k, IsColour M (labels M.carrier R) k := by
  let S := insert ∅ (ZFSet.prod (finSubsetsIn M.carrier ZFSet.omega) (sepA M.carrier))
  have hF : finSubsetsIn M.carrier ZFSet.omega.{u} ∈ M.carrier := finSubsetsIn_mem omega_mem
  have hSA := prod_mem hF (sepA_mem (N := M.carrier))
  have hS : S ∈ M.carrier := insert_mem (empty_mem _) hSA
  have hc : IsCountableIn M.carrier S := isCountableIn_insert (empty_mem _) hSA <|
    isCountableIn_prod hF sepA_mem (isCountableIn_finSubsetsIn omega_mem isCountableIn_omega)
      (isCountableIn_finSubsetsIn (prod_mem omega_mem rndBinSeqs_mem)
        (isCountableIn_prod omega_mem rndBinSeqs_mem isCountableIn_omega
          isCountableIn_rndBinSeqs))
  obtain ⟨k, hk, hki⟩ := hc
  have hw {w : ZFSet.{u}} (hw : w ∈ labels M.carrier R) : pairFst w ∈ S := by
    rcases ZFSet.mem_insert_iff.1 hw with rfl | hw
    · rw [pairFst_empty]
      exact ZFSet.mem_insert _ _
    · obtain ⟨σ, hσ, ρ, hρ, rfl⟩ := ZFSet.mem_prod.1 hw
      rw [pairFst_pair]
      exact ZFSet.mem_insert_of_mem _ hσ
  exact ⟨k, hk, fun w h ↦ apply_mem_codomain hki.1 (hw h),
    fun w h w' h' he ↦ hki.apply_inj (hw h) (hw h') he⟩

/-- The stage satisfies the countable chain condition. -/
theorem Follows.stageCCC {k : ZFSet.{u}} (hk : IsColour M I.W k) {hβ : β ∈ I.L}
    (h : Follows I hb hbf hβ) : I.StageCCC hb hbf (pointPoset M.carrier) hβ := by
  refine I.stageCCC_pointPoset hb hbf hβ fun hg K hK ↦ ?_
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hW := hs I.W_mem
  have hkm := hs hk.1
  obtain ⟨c, hc, hcf, hce⟩ := exists_selector_of_definable hW omega_mem
    (P := fun w n ↦ n = apply k (pairFst w)) (by unfold pairFst; zfdef) fun w hw ↦
      ⟨_, hk.2.1 w hw, rfl⟩
  refine FarQSetRows.HasLinkedColouring.hasCCC ⟨c, hc, hcf, fun x hx y hy n h1 h2 ↦ ?_⟩
  have hfn := isFunction_of_isFunc hcf
  have he : apply k (pairFst x) = apply k (pairFst y) := by
    rw [← hce x hx, ← hce y hy, apply_eq_of_mem hfn h1, apply_eq_of_mem hfn h2]
  exact (h K hK).linked hx hy (hk.2.2 x hx y hy he)

theorem hasCCC {k : ZFSet.{u}} (hk : IsColour M I.W k) {α : ZFSet.{u}} (hα : α ∈ insert I.L I.L)
    (h : ∀ β (hβ : β ∈ I.L), β ∈ α → Follows I hb hbf hβ) :
    HasCCC M.carrier (I.poset book hb hbf α hα) :=
  I.ccc hb hbf α hα fun β hβ hβα ↦ (h β hβ hβα).stageCCC hk

/-- The array of colours of the labels. -/
theorem exists_groundColours {k : ZFSet.{u}} (hk : IsColour M I.W k)
    (h : ∀ β (hβ : β ∈ I.L), Follows I hb hbf hβ) : ∃ C, GroundColours I hb hbf C := by
  have hkm := hk.1
  have hWL := prod_mem I.L_mem I.W_mem
  obtain ⟨C, hC, -, hCe⟩ := exists_selector_of_definable hWL omega_mem
    (P := fun x n ↦ n = apply k (pairFst (pairSnd x))) (by unfold pairFst pairSnd; zfdef)
      fun x hx ↦ by
        obtain ⟨β, hβ, w, hw, rfl⟩ := ZFSet.mem_prod.1 hx
        exact ⟨_, by rw [pairSnd_pair]; exact hk.2.1 w hw, rfl⟩
  have he {β w} (hβ : β ∈ I.L) (hw : w ∈ I.W) : apply C (ZFSet.pair β w) = apply k (pairFst w) := by
    rw [hCe _ (ZFSet.pair_mem_prod.2 ⟨hβ, hw⟩), pairSnd_pair]
  refine ⟨C, hC, fun β hβ w hw ↦ he hβ hw ▸ hk.2.1 w hw, fun β hβ hg K hK x hx y hy hxy ↦ ?_⟩
  rw [he hβ hx, he hβ hy] at hxy
  exact (h β hβ K hK).linked hx hy (hk.2.2 x hx y hy hxy)

end Frame

/-- The size of the iterand. -/
theorem hasInjectionIn_cond {V : Set ZFSet.{u}} [TransitiveModel V] {U : ZFSet.{u}} (hU : U ∈ V)
    (hu : Ultra V U) (hR : R ∈ V) (hc : IsCardinalIn V R) (hω : ZFSet.omega ⊆ R)
    (hp : HasInjectionIn V (powersetIn V ZFSet.omega) R) : HasInjectionIn V (cond V U) R := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hP := powersetIn_mem hw
  have hF : finSubsetsIn V ZFSet.omega.{u} ∈ V := finSubsetsIn_mem hw
  have hωR := hasInjectionIn_of_subset hw hω
  have hUR := hasInjectionIn_trans hU hP hR (hasInjectionIn_of_subset hU hu.sub) hp
  have hB := rndBinSeqs_mem (M := V)
  have hBR := hasInjectionIn_trans hB hw hR isCountableIn_rndBinSeqs hωR
  have hC := cantorRealsIn_mem (M := V)
  have hCR := hasInjectionIn_trans hC hP hR hasInjectionIn_cantorRealsIn_powerset_omega hp
  have hf {A : ZFSet.{u}} (hA : A ∈ V) (h : HasInjectionIn V A R) :
      HasInjectionIn V (finSubsetsIn V A) R := hasInjectionIn_finSubsetsIn hA hR hc hω h
  have hm {A B : ZFSet.{u}} (hA : A ∈ V) (hB : B ∈ V) (h : HasInjectionIn V A R)
      (h' : HasInjectionIn V B R) : HasInjectionIn V (ZFSet.prod A B) R :=
    hasInjectionIn_prod_of_bounds hR hc hω hA hB h h'
  have hfU := finSubsetsIn_mem hU
  have hSP := sepP_mem hC
  have hsA := sepA_mem (N := V)
  have hsB := finSubsetsIn_mem (prod_mem hw hC)
  refine hm (prod_mem hF hfU) hSP (hm hF hfU (hf hw hωR) (hf hU hUR))
    (hasInjectionIn_trans hSP (prod_mem hsA hsB) hR (hasInjectionIn_of_subset hSP fun p hp ↦ ?_)
      (hm hsA hsB (hf (prod_mem hw hB) (hm hw hB hωR hBR))
        (hf (prod_mem hw hC) (hm hw hC hωR hCR))))
  obtain ⟨a, ha, E, hE, rfl, -⟩ := exists_of_mem_sepP hp
  exact ZFSet.pair_mem_prod.2 ⟨ha, hE⟩

/-- There are at most `R` labels. -/
theorem hasInjectionIn_labels {V : Set ZFSet.{u}} [TransitiveModel V] (hR : R ∈ V)
    (hc : IsCardinalIn V R) (hω : ZFSet.omega ⊆ R) : HasInjectionIn V (labels V R) R := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hF : finSubsetsIn V ZFSet.omega.{u} ∈ V := finSubsetsIn_mem hw
  have hωR := hasInjectionIn_of_subset hw hω
  have hB := rndBinSeqs_mem (M := V)
  have hsA := sepA_mem (N := V)
  have h1 : HasInjectionIn V (ZFSet.prod (ZFSet.prod (finSubsetsIn V ZFSet.omega) (sepA V)) R) R :=
    hasInjectionIn_prod_of_bounds hR hc hω (prod_mem hF hsA) hR
      (hasInjectionIn_trans (prod_mem hF hsA) hw hR
        (isCountableIn_prod hF hsA (isCountableIn_finSubsetsIn hw isCountableIn_omega)
          (isCountableIn_finSubsetsIn (prod_mem hw hB)
            (isCountableIn_prod hw hB isCountableIn_omega isCountableIn_rndBinSeqs))) hωR)
      (hasInjectionIn_refl hR)
  exact hasInjectionIn_insert_of_infinite hR hωR (prod_mem (prod_mem hF hsA) hR) (empty_mem V) h1

/-- There is a suitable size for each infinite cardinal `ν`. -/
theorem exists_index {V : Set ZFSet.{u}} [TransitiveModel V] {ν : ZFSet.{u}} (hν : ν ∈ V)
    (hc : IsCardinalIn V ν) (hω : ZFSet.omega ⊆ ν) :
    ∃ R ∈ V, IsCardinalIn V R ∧ ZFSet.omega ⊆ R ∧ HasInjectionIn V ν R ∧
      HasInjectionIn V (funsIn V ZFSet.omega R) R := by
  have hP := powersetIn_mem hν
  have hR := cardIn_mem hP
  have h1 := hasInjectionIn_cardIn hP
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hνR := hasInjectionIn_trans hν hP hR (inj_power hν hc) h1
  have hωR := hasInjectionIn_trans hw hν hR (hasInjectionIn_of_subset hw hω) hνR
  have hcR := isCardinalIn_cardIn hP
  refine ⟨_, hR, hcR, omega_subset_cardIn hP
    (hasInjectionIn_trans hw hν hP (hasInjectionIn_of_subset hw hω) (inj_power hν hc)), hνR, ?_⟩
  have hF := funsIn_mem hw hR
  have hωR' := prod_mem hw hR
  exact hasInjectionIn_trans hF hP hR (subsets_power hν hc hω hF hωR'
    (hasInjectionIn_trans hωR' hR hP
      (hasInjectionIn_prod_of_infinite hR hωR hw hR hωR (hasInjectionIn_refl hR))
      (hasInjectionIn_cardIn_rev hP)) (fun f hf ↦ ((mem_funsIn hw hR).1 hf).2.1) fun f hf ↦ by
        obtain ⟨hfm, hff⟩ := (mem_funsIn hw hR).1 hf
        refine hasInjectionIn_of_selector (P := fun z n ↦ n = pairFst z) hfm hν
          (by unfold pairFst; zfdef) (fun z hz ↦ ?_) fun z hz z' hz' n _ h h' ↦ ?_
        · obtain ⟨n, hn, y, -, rfl⟩ := ZFSet.mem_prod.1 (hff.1 hz)
          exact ⟨n, hω hn, (pairFst_pair _ _).symm⟩
        · obtain ⟨n, hn, y, -, rfl⟩ := ZFSet.mem_prod.1 (hff.1 hz)
          obtain ⟨n', hn', y', -, rfl⟩ := ZFSet.mem_prod.1 (hff.1 hz')
          rw [pairFst_pair] at h h'
          obtain rfl := h.symm.trans h'
          rw [(isFunction_of_isFunc hff).2 _ _ _ hz hz']) h1

private theorem exists_formula {W : ZFSet.{u}} (hW : W ∈ M.carrier) :
    ∃ (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) (σ : ℕ → ZFSet.{u}),
      PureFormula Φ ∧ (∀ i, σ i ∈ M.carrier) ∧
      ∀ (V : Set ZFSet.{u}) [TransitiveModel V], M.carrier ⊆ V →
        ∀ r ∈ V, ∀ Z ∈ V, ∀ g ∈ V, ∀ β ∈ V,
          (Φ V (envCons r (envCons Z (envCons g (envCons β σ)))) ↔ Rule V W β g r) := by
  obtain ⟨φ, hφ⟩ := uniform_rule.{u}
  refine ⟨fun V ρ ↦ Realize V φ ρ, fun _ ↦ W, ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩, fun _ ↦ hW,
    fun V _ hu r hr Z hz g hg β hβ ↦ ?_⟩
  exact hφ V _ (envCons_mem hr (envCons_mem hz (envCons_mem hg (envCons_mem hβ fun i ↦ hu hW))))

/-- **The iteration.** Let `R` be an infinite cardinal with `R ^ ω = R` and let `ν` have size at
most `R`. There is an iteration of length `ν` whose iterands all follow the rule. -/
theorem exists_book (hν : ν ∈ M.carrier) (ho : ZFSet.IsOrdinal ν) (hR : R ∈ M.carrier)
    (hc : IsCardinalIn M.carrier R) (hω : ZFSet.omega ⊆ R) (hνR : HasInjectionIn M.carrier ν R)
    (hRR : HasInjectionIn M.carrier (funsIn M.carrier ZFSet.omega R) R) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (frame M hν ho hR).L (frame M hν ho hR).names book),
      ∀ β (hβ : β ∈ (frame M hν ho hR).L), Follows (frame M hν ho hR) hb hbf hβ := by
  let I := frame M hν ho hR
  have hWe : I.W = labels M.carrier R := rfl
  obtain ⟨k, hk⟩ := exists_colour (M := M) (R := R)
  obtain ⟨Φ, σ, hΦ, hσ, h⟩ := exists_formula (M := M) I.W_mem
  obtain ⟨A, hA, hAi⟩ := I.exists_definable_with_generic hΦ hσ
  have h0 := I.emptyName_mem
  have key {book : ZFSet.{u}} (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
      {β : ZFSet.{u}} (hβ : β ∈ I.L) {F : ZFSet.{u}} (hF : F ∈ I.names) (K : Set ZFSet.{u})
      (hK : IsGeneric (I.before hb hbf hβ) K) :
      Φ (M.extend _ hK).carrier (envCons (I.eval F (genericSet (I.before hb hbf hβ) K))
        (envCons (I.eval I.emptyName (genericSet (I.before hb hbf hβ) K))
          (envCons (genericSet (I.before hb hbf hβ) K) (envCons β σ)))) ↔
      Rule (M.extend _ hK).carrier I.W β (genericSet (I.before hb hbf hβ) K)
        (I.eval F (genericSet (I.before hb hbf hβ) K)) := by
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hg := genericSet_mem_genericExtension _ hK.toIsFilter
    exact h _ hs _ (I.eval_mem_ext hs hF hg) _ (I.eval_mem_ext hs h0 hg) _ hg _
      (hs (TransitiveModel.trans I.L_mem hβ))
  have hD : Definable3 M.carrier fun β l F ↦ A β l F I.emptyName := by
    refine (DefinablePred.bex_const TransitiveModel.trans
      (singleton_mem (TransitiveModel.trans I.names_mem h0))
      (hA.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0))).of_iff fun ρ _ ↦ ?_
    simp only [ZFSet.mem_singleton, exists_eq_left, envCons_zero, envCons_succ, Function.comp_apply]
  obtain ⟨C, hC, hu, hs⟩ := FSBook.exists_choice I.names_mem h0 hD
  obtain ⟨book, hb, hbf, hbC⟩ := I.exists_dynamic_book h0 hC
    fun α hα l hl ↦ hu α (TransitiveModel.trans I.L_mem hα) l hl
  refine ⟨book, hb, hbf, fun α ↦ ?_⟩
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  intro hα
  have hccc : HasCCC M.carrier (I.before hb hbf hα) :=
    hasCCC (I := I) hk (ZFSet.mem_insert_of_mem _ hα) fun β hβ hβα ↦ ih β hβα hβ
  obtain ⟨F, hF, hf⟩ := I.exists_name_with_generic hb hbf hΦ hσ hα hccc h0 fun K hK ↦ by
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hg := genericSet_mem_genericExtension _ hK.toIsFilter
    have hαM := TransitiveModel.trans hν hα
    have hsize : HasInjectionIn M.carrier (I.conds α) R :=
      hasInjectionIn_finPartialFunsIn hαM I.W_mem hR hc hω (hasInjectionIn_trans hαM hν hR
        (hasInjectionIn_of_subset hαM (ho.isTransitive _ hα)) hνR) (hasInjectionIn_labels hR hc hω)
    have hpow := ch_ccc_powerset_omega_bound M _ hccc hR hω hRR hsize hK
    obtain ⟨r, hr, hrs, hrule⟩ := exists_rule (V := (M.extend _ hK).carrier) (β := α)
      (g := genericSet (I.before hb hbf hα) K) (hs hR) fun U hU hu ↦
        hasInjectionIn_cond hU hu (hs hR) (ccc_preserves_cardinals M _ hccc hK hR hc) hω hpow
    rw [labels_eq hs] at hrs hrule
    exact ⟨r, hr, hrs, (h _ hs _ hr _ (I.eval_mem_ext hs h0 hg) _ hg _
      (hs (TransitiveModel.trans I.L_mem hα))).2 hrule⟩
  intro K hK
  refine (key hb hbf hα (apply_mem_codomain hbf hα) K hK).1
    ((hAi book hb hbf α hα _ (apply_mem_codomain hbf hα) _ h0).1 ?_ K hK)
  exact hs _ _ _ (hbC α hα) ⟨F, hF, (hAi book hb hbf α hα F hF _ h0).2 hf⟩

end TopologyByExample.Forcing.ProductModel
