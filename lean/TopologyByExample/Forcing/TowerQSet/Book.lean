/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Book
public import TopologyByExample.Forcing.TowerQSet.Property
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.MixedIteration.Basic
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerSouslin.Book
import all TopologyByExample.Forcing.HechlerQSet.Book
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Iterations with Laver-Prikry posets

Under GCH there is a finite support iteration of length `ω₂` which uses four kinds of iterands:
Hechler forcing, the posets which avoid the ideals given by a sequence `B` and a relation, the
Laver-Prikry posets for a sequence `A`, and the names which have a given first-order property. The
bookkeeping function lists names. The empty name stands for Hechler forcing, and one name of a
relation with a single element stands for the Laver-Prikry posets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel ZFFormula Avoid

section Names

variable {N : Set ZFSet.{u}} [TransitiveModel N] {a g : ZFSet.{u}}

/-- The name with value `a` at `(∅, ∅)` and empty value elsewhere. -/
private noncomputable def mark (N : Set ZFSet.{u}) [TransitiveModel N] (a : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.pairSep (fun z v ↦ z = ZFSet.pair ∅ ∅ ∧ v = a ∨ z ≠ ZFSet.pair ∅ ∅ ∧ v = ∅)
    (ZFSet.prod (aleph1In N) (aleph1In N)) (cntSubsetsIn N (fsDomain N (aleph2In N)))

private theorem zero_mem : ZFSet.pair ∅ ∅ ∈ ZFSet.prod (aleph1In N) (aleph1In N) :=
  have h := omega_subset_aleph1In (M := N) ZFSet.omega_zero
  ZFSet.pair_mem_prod.mpr ⟨h, h⟩

private theorem mem_mark {z v : ZFSet.{u}} : ZFSet.pair z v ∈ mark N a ↔
    z ∈ ZFSet.prod (aleph1In N) (aleph1In N) ∧ v ∈ cntSubsetsIn N (fsDomain N (aleph2In N)) ∧
      (z = ZFSet.pair ∅ ∅ ∧ v = a ∨ z ≠ ZFSet.pair ∅ ∅ ∧ v = ∅) :=
  Filling.pair_mem_pairSep

private theorem cnt_of_finite (h : a ∈ N) (hf : IsFiniteIn N a)
    (hs : a ⊆ fsDomain N (aleph2In N)) : a ∈ cntSubsetsIn N (fsDomain N (aleph2In N)) :=
  (mem_cntSubsetsIn (fsDomain_mem aleph2In_mem)).mpr ⟨h, hs, isCountableIn_of_isFiniteIn h hf⟩

private theorem cnt_singleton :
    {∅} ∈ cntSubsetsIn N (fsDomain N (aleph2In N)) := by
  refine cnt_of_finite (singleton_mem (empty_mem N)) ?_ fun x hx ↦ ?_
  · exact isFiniteIn_insert (empty_mem N) (empty_mem N) isFiniteIn_empty
  · rw [ZFSet.mem_singleton.mp hx]
    exact empty_mem_fsDomain aleph2In_mem

private theorem cnt_pair :
    {∅, {ZFSet.pair ∅ ∅}} ∈ cntSubsetsIn N (fsDomain N (aleph2In N)) := by
  have h0 := empty_mem N
  have hp := pair_mem h0 h0
  have hs := singleton_mem hp
  have h1 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have h2 : (∅ : ZFSet.{u}) ∈ aleph2In N :=
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In h1
  refine cnt_of_finite (insert_mem h0 (singleton_mem hs)) ?_ fun x hx ↦ ?_
  · exact isFiniteIn_insert h0 (singleton_mem hs) (isFiniteIn_insert hs h0 isFiniteIn_empty)
  rcases ZFSet.mem_pair.mp hx with rfl | rfl
  · exact empty_mem_fsDomain aleph2In_mem
  refine (mem_fsDomain aleph2In_mem).mpr ⟨hs, fun z hz ↦ ?_, ⟨fun z hz ↦ ?_, ?_⟩, ?_⟩
  · rw [ZFSet.mem_singleton.mp hz]
    exact ZFSet.pair_mem_prod.mpr ⟨h2, h1⟩
  · exact ⟨_, _, ZFSet.mem_singleton.mp hz⟩
  · intro x y y' h h'
    exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).2.trans
      (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h')).2.symm
  · have : dom {ZFSet.pair (∅ : ZFSet.{u}) ∅} = {∅} := by
      ext x
      rw [mem_dom, ZFSet.mem_singleton]
      exact ⟨fun ⟨y, h⟩ ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).1,
        fun h ↦ ⟨∅, h ▸ ZFSet.mem_singleton.mpr rfl⟩⟩
    rw [this]
    exact isFiniteIn_insert h0 h0 isFiniteIn_empty

private theorem mark_mem (ha : a ∈ cntSubsetsIn N (fsDomain N (aleph2In N))) :
    mark N a ∈ fsNicePreorders N := by
  have hO := prod_mem (aleph1In_mem (M := N)) aleph1In_mem
  have hC := cntSubsetsIn_mem (fsDomain_mem (aleph2In_mem (M := N)))
  have h0 := empty_mem N
  have h0C : (∅ : ZFSet.{u}) ∈ cntSubsetsIn N (fsDomain N (aleph2In N)) :=
    cnt_of_finite h0 isFiniteIn_empty (ZFSet.empty_subset _)
  refine (mem_funsIn hO hC).mpr ⟨pairSep_mem ((((PureDelta0.eq 0 2).and
    (PureDelta0.eq 1 3)).or ((PureDelta0.eq 0 2).not.and (PureDelta0.isEmpty 1))).toDefinable2
      (M := N) [ZFSet.pair ∅ ∅, a] (by simp [pair_mem h0 h0, trans hC ha]) |>.of_iff
        fun _ _ ↦ Iff.rfl) hO hC, Filling.pairSep_subset, fun z hz ↦ ?_⟩
  by_cases h : z = ZFSet.pair ∅ ∅
  · refine ⟨a, mem_mark.mpr ⟨hz, ha, .inl ⟨h, rfl⟩⟩, fun v hv ↦ ?_⟩
    obtain ⟨-, -, h' | h'⟩ := mem_mark.mp hv
    exacts [h'.2, (h'.1 h).elim]
  · refine ⟨∅, mem_mark.mpr ⟨hz, h0C, .inr ⟨h, rfl⟩⟩, fun v hv ↦ ?_⟩
    obtain ⟨-, -, h' | h'⟩ := mem_mark.mp hv
    exacts [(h h'.1).elim, h'.2]

private theorem isFunction_nice {F : ZFSet.{u}} (hF : F ∈ fsNicePreorders N) : IsFunction F :=
  isFunction_of_isFunc ((mem_funsIn (prod_mem aleph1In_mem aleph1In_mem)
    (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp hF).2

private theorem apply_mark (ha : a ∈ cntSubsetsIn N (fsDomain N (aleph2In N))) :
    apply (mark N a) (ZFSet.pair ∅ ∅) = a :=
  apply_eq_of_mem (isFunction_nice (mark_mem ha)) (mem_mark.mpr ⟨zero_mem, ha, .inl ⟨rfl, rfl⟩⟩)

/-- The marked name denotes the relation with the only element `(∅, ∅)`. -/
private theorem eval_mark (ha : a ∈ cntSubsetsIn N (fsDomain N (aleph2In N))) (hg : ∅ ∈ g)
    (h : ∅ ∈ a) : fsEvalRel N (mark N a) g = {ZFSet.pair ∅ ∅} := by
  ext z
  rw [ZFSet.mem_singleton]
  refine ZFSet.mem_sep.trans ⟨fun ⟨hz, t, ht, _⟩ ↦ ?_, ?_⟩
  · by_contra hne
    have h0C : (∅ : ZFSet.{u}) ∈ cntSubsetsIn N (fsDomain N (aleph2In N)) :=
      cnt_of_finite (empty_mem N) isFiniteIn_empty (ZFSet.empty_subset _)
    rw [apply_eq_of_mem (isFunction_nice (mark_mem ha))
      (mem_mark.mpr ⟨hz, h0C, .inr ⟨hne, rfl⟩⟩)] at ht
    exact ZFSet.notMem_empty _ ht
  · rintro rfl
    exact ⟨zero_mem, ∅, (apply_mark ha).symm ▸ h, hg⟩

private theorem apply_bad {z : ZFSet.{u}} (hz : z ∈ ZFSet.prod (aleph1In N) (aleph1In N)) :
    apply (b3FBad N) z = ∅ :=
  apply_eq_of_mem (isFunction_nice b3FBad_mem_fsNicePreorders)
    (ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.mem_singleton.mpr rfl⟩)

private theorem eval_bad : fsEvalRel N (b3FBad N) g = ∅ := by
  refine (ZFSet.eq_empty _).mpr fun z hz ↦ ?_
  obtain ⟨hz, t, ht, -⟩ := ZFSet.mem_sep.mp hz
  exact ZFSet.notMem_empty _ (apply_bad hz ▸ ht)

private theorem mark_ne_bad (ha : a ∈ cntSubsetsIn N (fsDomain N (aleph2In N))) (h : ∅ ∈ a) :
    mark N a ≠ b3FBad N := fun he ↦ by
  have h1 := apply_mark ha
  rw [he, apply_bad zero_mem] at h1
  rw [← h1] at h
  exact ZFSet.notMem_empty _ h

private theorem mark_pair_ne : mark N {∅, {ZFSet.pair ∅ ∅}} ≠ mark N {∅} := fun he ↦ by
  have h1 := apply_mark (N := N) cnt_pair
  rw [he, apply_mark cnt_singleton] at h1
  have h2 : ({ZFSet.pair ∅ ∅} : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) :=
    h1 ▸ ZFSet.mem_pair.mpr (.inr rfl)
  exact ZFSet.notMem_empty _ (ZFSet.mem_singleton.mp h2 ▸ ZFSet.mem_singleton.mpr rfl)

end Names

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- In every generic extension by stage `α` the name `F` denotes a copy of a Laver-Prikry poset. -/
@[expose] def AlwaysPrikry (A F : ZFSet.{u}) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) : Prop :=
  ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hα) K),
    Prikry (M.extend _ hK).carrier A (fsEvalRel M.carrier F
      (genericSet (FSBook.before M hb hbf hα) K)) (aleph1In M.carrier)

private theorem not_always {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} {p F α : ZFSet.{u}}
    (hr0 : ∀ T R, Ψ T (FSBook.env R (aleph1In M.carrier) p) →
      ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ R) (hα : α ∈ aleph2In M.carrier)
    (h : ∀ K, IsGeneric (FSBook.before M hb hbf hα) K → ∃ ξ ∈ aleph1In M.carrier,
      ZFSet.pair ξ ξ ∉ fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K)) :
    ¬ FSBook.Always M hb hbf Ψ p F hα := fun hl ↦ by
  obtain ⟨K, hK, -⟩ := exists_generic M (FSBook.before M hb hbf hα)
    (FSBook.before M hb hbf hα).one_mem_P
  obtain ⟨ξ, hξ, hn⟩ := h K hK
  exact hn (hr0 _ _ (hl K hK) ξ hξ)

private theorem stage_ch (hCH : CHIn M.carrier) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    {K : Set ZFSet.{u}} (hK : IsGeneric (FSBook.before M hb hbf hα) K) :
    aleph1In (M.extend _ hK).carrier = aleph1In M.carrier ∧ CHIn (M.extend _ hK).carrier := by
  have hccc := fsIter_hasCCC M hb hbf α (ZFSet.mem_insert_of_mem _ hα)
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hK
  have := b3_ch_ccc_powerset_omega_bound M _ hccc aleph1In_mem omega_subset_aleph1In
    (b3_hasInjectionIn_funsIn_omega_aleph1_of_ch hCH) (b3_hasInjectionIn_fsDomain_aleph1 hα) hK
  refine ⟨h1, ?_⟩
  change HasInjectionIn _ (powersetIn _ ZFSet.omega) (aleph1In _)
  rwa [h1]

private theorem exists_prikry_stage (hCH : CHIn M.carrier) (A : ZFSet.{u}) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (FSBook.before M hb hbf hα) K) :
    ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
      Prikry (M.extend _ hK).carrier A R (aleph1In M.carrier) := by
  obtain ⟨h1, hCH'⟩ := stage_ch M hb hbf hCH hα hK
  exact h1 ▸ exists_prikry hCH' A

/-- If the sequence `A` is narrow at the stage, then the ultrafilter is good. -/
theorem AlwaysPrikry.exists_good (hCH : CHIn M.carrier) {A F α : ZFSet.{u}}
    {hα : α ∈ aleph2In M.carrier} (hc : AlwaysPrikry M hb hbf A F hα) (hA : A ∈ M.carrier)
    {K : Set ZFSet.{u}} (hK : IsGeneric (FSBook.before M hb hbf hα) K)
    (hN : Narrow (M.extend _ hK).carrier A (aleph1In M.carrier)) :
    ∃ U ∈ (M.extend _ hK).carrier, Good (M.extend _ hK).carrier A (aleph1In M.carrier) U ∧
      ∃ e ∈ (M.extend _ hK).carrier, IsCopy (dual (M.extend _ hK).carrier U)
        (fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K))
        (aleph1In M.carrier) e := by
  obtain ⟨h1, hCH'⟩ := stage_ch M hb hbf hCH hα hK
  obtain ⟨U, hU, -, -, hg, e, he, h⟩ := hc K hK
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  exact ⟨U, hU, hg (h1 ▸ Tower.exists_good hCH' (hsub hA) (h1.symm ▸ hN)), e, he, h⟩

/-- A name for copies of the poset is good, and its values are σ-centred. -/
theorem AlwaysPrikry.stageGood {A F α : ZFSet.{u}} {hα : α ∈ aleph2In M.carrier}
    (hF : F ∈ fsNicePreorders M.carrier) (hc : AlwaysPrikry M hb hbf A F hα) :
    ∃ hG : FSStageGood M.carrier α (fsIterLe M.carrier book α) F,
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hα) K),
        IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M hb hbf
          (ZFSet.mem_insert_of_mem _ hα) hF hG.1 hK) := by
  have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F :=
    (fsIter_isPreorder_iff M hb hbf hα' hF).mpr fun K hK ↦ (hc K hK).preorder ZFSet.sep_subset
  have hs (K) (hK : IsGeneric (FSBook.before M hb hbf hα) K) :
      IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M hb hbf hα' hF hpre hK) :=
    (hc K hK).isSigmaCentredIn rfl rfl
  exact ⟨⟨hpre, (fsIter_isCCC_iff M hb hbf hα' hF hpre (fsIter_hasCCC M hb hbf α hα')).mpr
    fun K hK ↦ isSigmaCentredIn_implies_hasCCC _ (hs K hK)⟩, hs⟩

/-- Under GCH, for each first-order property `Ψ` of relations on `ω₁` which implies reflexivity,
there is an iteration whose iterands have property `Ψ`, or are copies of Hechler forcing, or of a
poset which avoids the ideal given by `B` and some relation, or of a Laver-Prikry poset for `A`.
Each of the four kinds is used cofinally often: the first for each name which has property `Ψ` at
all late stages, and the third for each nontrivial name which does not. -/
theorem exists_tower_book (hGCH : GCHIn M.carrier) (hCH : CHIn M.carrier)
    {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΨ : PureFormula Ψ) {p A B : ZFSet.{u}}
    (hp : p ∈ M.carrier) (hr0 : ∀ T R, Ψ T (FSBook.env R (aleph1In M.carrier) p) →
      ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ R) (hA : A ∈ M.carrier) (hB : B ∈ M.carrier) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book),
      (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
        FSBook.Always M hb hbf Ψ p (apply book α) hα ∨
          Hechler.AlwaysCopy M hb hbf (apply book α) hα ∨
          (∃ F₀ ∈ fsNicePreorders M.carrier, Avoid.AlwaysCopy M hb hbf B F₀ (apply book α) hα) ∨
          AlwaysPrikry M hb hbf A (apply book α) hα) ∧
      (∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
          FSBook.Always M hb hbf Ψ p F hα) →
        ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F) ∧
      (∀ α₀ ∈ aleph2In M.carrier, ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
        Hechler.AlwaysCopy M hb hbf (apply book α) hα) ∧
      (∀ α₀ ∈ aleph2In M.carrier, ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
        AlwaysPrikry M hb hbf A (apply book α) hα) ∧
      ∀ F₀ ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
          ¬ FSBook.Always M hb hbf Ψ p F₀ hα ∧ ∃ K, IsGeneric (FSBook.before M hb hbf hα) K ∧
            fsEvalRel M.carrier F₀ (genericSet (FSBook.before M hb hbf hα) K) ≠ ∅) →
        ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
          Avoid.AlwaysCopy M hb hbf B F₀ (apply book α) hα := by
  obtain ⟨raw, hr, hrf, hrh⟩ := exists_fsBookkeeping_of_gch (M := M.carrier) hGCH
  obtain ⟨Φ, hΦ, hspec⟩ := Hechler.exists_property.{u}
  obtain ⟨Θ, hΘ, hspecΘ⟩ := Avoid.exists_property.{u}
  obtain ⟨Λ, hΛ, hspecΛ⟩ := Tower.exists_property.{u}
  obtain ⟨φ, hφ⟩ := FSBook.exists_formula hΦ
  obtain ⟨ψ, hψ⟩ := FSBook.exists_formula hΨ
  obtain ⟨θ, hθ⟩ := FSBook.exists_formula_pair hΘ
  obtain ⟨χ, hχ⟩ := FSBook.exists_formula hΛ
  have hri := isFunction_of_isFunc hrf
  have hNM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  have hFSM : Hechler.FS.{u} ∈ M.carrier := Hechler.FS_mem
  have hbad : b3FBad M.carrier ∈ fsNicePreorders M.carrier := b3FBad_mem_fsNicePreorders
  let b := mark M.carrier {∅}
  have hbN : b ∈ fsNicePreorders M.carrier := mark_mem cnt_singleton
  have hqM : ZFSet.pair Hechler.FS A ∈ M.carrier := pair_mem hFSM hA
  let c := ZFSet.pair Hechler.FS B
  have hcM : c ∈ M.carrier := pair_mem hFSM hB
  let L₁ (α l F : ZFSet.{u}) := FSBook.Loc M.carrier ψ p α l ∅ F
  let L₂ (α l F : ZFSet.{u}) := FSBook.Loc M.carrier φ Hechler.FS α l ∅ F
  let L₃ (α l F₀ F : ZFSet.{u}) := FSBook.Loc M.carrier θ (ZFSet.pair F₀ c) α l ∅ F
  let L₄ (α l F : ZFSet.{u}) := FSBook.Loc M.carrier χ (ZFSet.pair Hechler.FS A) α l ∅ F
  let P (α l F : ZFSet.{u}) := ∃ F₀ ∈ fsNicePreorders M.carrier, ZFSet.pair α F₀ ∈ raw ∧
    ((L₁ α l F₀ ∧ F = F₀) ∨ (¬ L₁ α l F₀ ∧ ((F₀ = b3FBad M.carrier ∧ L₂ α l F) ∨
      (F₀ ≠ b3FBad M.carrier ∧ ((F₀ = b ∧ L₄ α l F) ∨ (F₀ ≠ b ∧ L₃ α l F₀ F))))))
  have hP : Definable3 M.carrier P := by
    -- the variables are `F₀, α, l, F`
    have h₁ := (FSBook.definable_loc (M := M.carrier) ψ hp 2 3 0 1).spec (empty_mem M.carrier)
    have h₂ := (FSBook.definable_loc (M := M.carrier) φ hFSM 2 3 0 4).spec (empty_mem M.carrier)
    have h₃ := FSBook.definable_loc_pair (M := M.carrier) θ hcM 1 2 3 0
    have h₄ := (FSBook.definable_loc (M := M.carrier) χ hqM 2 3 0 4).spec (empty_mem M.carrier)
    exact (DefinablePred.bex_const trans hNM
      ((Delta0Pred.pair_mem_const trans nonempty hr 1 0).toDefinable.and
        ((h₁.and (DefinablePred.eq nonempty 3 0)).or (h₁.not.and
          (((DefinablePred.eq_const (trans hNM hbad) 0).and h₂).or
            ((DefinablePred.eq_const (trans hNM hbad) 0).not.and
              (((DefinablePred.eq_const (trans hNM hbN) 0).and h₄).or
                ((DefinablePred.eq_const (trans hNM hbN) 0).not.and h₃)))))))).of_iff
              fun _ _ ↦ Iff.rfl
  obtain ⟨C, hC, hu, hs⟩ := FSBook.exists_choice (M := M.carrier) hNM FSBook.empty_nice hP
  obtain ⟨book, hb, hbf, hbC⟩ := b3_exists_dynamic_fsBook hC hu
  have h₁ {F α : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier) :
      L₁ α (fsIterLe M.carrier book α) F ↔ FSBook.Always M hb hbf Ψ p F hα :=
    FSBook.loc_iff M hb hbf hψ hp hF hα
  have h₂ {F α : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier)
      (h : L₂ α (fsIterLe M.carrier book α) F) : Hechler.AlwaysCopy M hb hbf F hα := fun K hK ↦
    (hspec _ _ _).mp ((FSBook.loc_iff M hb hbf hφ hFSM hF hα).mp h K hK)
  have h₄ {F α : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier)
      (h : L₄ α (fsIterLe M.carrier book α) F) : AlwaysPrikry M hb hbf A F hα := fun K hK ↦
    (hspecΛ _ _ _ _).mp ((FSBook.loc_iff M hb hbf hχ hqM hF hα).mp h K hK)
  have hreal {F₀ F α : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
      (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (FSBook.before M hb hbf hα) K) : Realize (M.extend _ hK).carrier θ
        (FSBook.env' F (genericSet (FSBook.before M hb hbf hα) K) (aleph1In M.carrier)
          (ZFSet.pair F₀ c)) ↔ ∃ e ∈ (M.extend _ hK).carrier,
            Avoid.IsCopy (small (M.extend _ hK).carrier B
                (fsEvalRel M.carrier F₀ (genericSet (FSBook.before M hb hbf hα) K)))
              (fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K))
              (aleph1In M.carrier) e := by
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hG : genericSet (FSBook.before M hb hbf hα) K ∈ (M.extend _ hK).carrier :=
      genericSet_mem_genericExtension _ hK.toIsFilter
    have hE {F : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) :=
      fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hs hF hG
    rw [hθ _ (trans (M := (M.extend _ hK).carrier)) F (hs (trans hNM hF)) F₀
      (hs (trans hNM hF₀)) _ hG _ (hs aleph1In_mem) c (hs hcM)
      (hs (pair_mem (trans hNM hF₀) hcM)) _ (hE hF) _ (hE hF₀)
      (FSBook.mem_evalRel_iff hF) (FSBook.mem_evalRel_iff hF₀)]
    exact hspecΘ _ _ _ _ _ (hs hB) (hE hF₀)
  have hpM {F₀ : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier) : ZFSet.pair F₀ c ∈ M.carrier :=
    pair_mem (trans hNM hF₀) hcM
  have h₃ {F₀ F α : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
      (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier)
      (h : L₃ α (fsIterLe M.carrier book α) F₀ F) : Avoid.AlwaysCopy M hb hbf B F₀ F hα :=
    fun K hK ↦ (hreal hF₀ hF hα K hK).mp ((FSBook.loc_iff_realize M hb hbf (hpM hF₀) hF
      hα).mp h K hK)
  have hraw {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (h : apply raw α = F) :
      ZFSet.pair α F ∈ raw := h ▸ pair_apply_mem hri ((dom_eq_of_isFunc hrf).symm ▸ hα)
  have hbP (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) :
      P α (fsIterLe M.carrier book α) (apply book α) := by
    refine hs _ _ _ (hbC α hα) ?_
    have hF₀ := apply_mem_codomain hrf hα
    by_cases h : L₁ α (fsIterLe M.carrier book α) (apply raw α)
    · exact ⟨_, hF₀, _, hF₀, hraw hα rfl, .inl ⟨h, rfl⟩⟩
    by_cases hbd : apply raw α = b3FBad M.carrier
    · obtain ⟨F, hF, hl⟩ := FSBook.exists_loc M hφ hFSM hb hbf hα fun K hK ↦ by
        obtain ⟨R, hR, hRs, h⟩ := Hechler.exists_copy M hb hbf hCH hα hK
        exact ⟨R, hR, hRs, (hspec _ _ _).mpr h⟩
      exact ⟨F, hF, _, hF₀, hraw hα rfl, .inr ⟨h, .inl ⟨hbd, hl⟩⟩⟩
    by_cases hbm : apply raw α = b
    · obtain ⟨F, hF, hl⟩ := FSBook.exists_loc M hχ hqM hb hbf hα fun K hK ↦ by
        obtain ⟨R, hR, hRs, h⟩ := exists_prikry_stage M hb hbf hCH A hα hK
        exact ⟨R, hR, hRs, (hspecΛ _ _ _ _).mpr h⟩
      exact ⟨F, hF, _, hF₀, hraw hα rfl, .inr ⟨h, .inr ⟨hbd, .inl ⟨hbm, hl⟩⟩⟩⟩
    · obtain ⟨F, hF, hl⟩ := FSBook.exists_loc_of_realize M θ (hpM hF₀) hb hbf hα
        (Q := fun K hK R ↦ ∃ e ∈ (M.extend _ hK).carrier, Avoid.IsCopy (small
          (M.extend _ hK).carrier B
          (fsEvalRel M.carrier (apply raw α) (genericSet (FSBook.before M hb hbf hα) K))) R
            (aleph1In M.carrier) e) (fun K hK F hF ↦ hreal hF₀ hF hα K hK) fun K hK ↦ by
          have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
          exact Avoid.exists_copy M hb hbf hCH hα hK (hs hB) (fsEvalRel_mem_ext
            (N := (M.extend _ hK).carrier) hs hF₀ (genericSet_mem_genericExtension _ hK.toIsFilter))
      exact ⟨F, hF, _, hF₀, hraw hα rfl, .inr ⟨h, .inr ⟨hbd, .inr ⟨hbm, hl⟩⟩⟩⟩
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hev {a : ZFSet.{u}} (ha : a ∈ cntSubsetsIn M.carrier (fsDomain M.carrier
      (aleph2In M.carrier))) (h : ∅ ∈ a) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
      {K : Set ZFSet.{u}} (hK : IsGeneric (FSBook.before M hb hbf hα) K) := eval_mark ha
        ((mem_genericSet hK.subset).mpr hK.one_mem : ∅ ∈ genericSet _ K) h
  refine ⟨book, hb, hbf, fun α hα ↦ ?_, fun F hF α₀ hα₀ h ↦ ?_, fun α₀ hα₀ ↦ ?_,
    fun α₀ hα₀ ↦ ?_, ?_⟩
  · have hF := apply_mem_codomain hbf hα
    obtain ⟨F₀, hF₀, -, ⟨h, he⟩ | ⟨-, ⟨-, h⟩ | ⟨-, ⟨-, h⟩ | ⟨-, h⟩⟩⟩⟩ := hbP α hα
    · exact .inl ((h₁ hF hα).mp (he ▸ h))
    · exact .inr (.inl (h₂ hF hα h))
    · exact .inr (.inr (.inr (h₄ hF hα h)))
    · exact .inr (.inr (.inl ⟨F₀, hF₀, h₃ hF₀ hF hα h⟩))
  · obtain ⟨α, hα, hα₀α, hrα⟩ := hrh F hF α₀ hα₀
    obtain ⟨F₀, hF₀, hr₀, h'⟩ := hbP α hα
    obtain rfl := hri.2 _ _ _ hr₀ (hraw hα hrα)
    exact ⟨α, hα, hα₀α, (h'.resolve_right fun h' ↦ h'.1 ((h₁ hF hα).mpr (h α hα hα₀α))).2⟩
  · obtain ⟨α, hα, hα₀α, hrα⟩ := hrh _ hbad α₀ hα₀
    obtain ⟨F₀, hF₀, hr₀, h'⟩ := hbP α hα
    obtain rfl := hri.2 _ _ _ hr₀ (hraw hα hrα)
    refine ⟨α, hα, hα₀α, h₂ (apply_mem_codomain hbf hα) hα ?_⟩
    rcases h' with ⟨h', -⟩ | ⟨-, h' | h'⟩
    · exact (not_always M hb hbf hr0 hα (fun K _ ↦ ⟨∅, h0, by
        rw [eval_bad]
        exact ZFSet.notMem_empty _⟩) ((h₁ hbad hα).mp h')).elim
    · exact h'.2
    · exact (h'.1 rfl).elim
  · obtain ⟨α, hα, hα₀α, hrα⟩ := hrh _ hbN α₀ hα₀
    obtain ⟨F₀, hF₀, hr₀, h'⟩ := hbP α hα
    obtain rfl := hri.2 _ _ _ hr₀ (hraw hα hrα)
    refine ⟨α, hα, hα₀α, h₄ (apply_mem_codomain hbf hα) hα ?_⟩
    rcases h' with ⟨h', -⟩ | ⟨-, h' | ⟨-, h' | h'⟩⟩
    · refine (not_always M hb hbf hr0 hα (fun K hK ↦ ⟨_, omega_subset_aleph1In
        (ZFSet.omega_succ ZFSet.omega_zero), fun hm ↦ ?_⟩) ((h₁ hbN hα).mp h')).elim
      rw [hev cnt_singleton (ZFSet.mem_singleton.mpr rfl) hα hK, ZFSet.mem_singleton] at hm
      have hs := ZFSet.mem_insert (∅ : ZFSet.{u}) ∅
      rw [(ZFSet.pair_inj.mp hm).1] at hs
      exact ZFSet.notMem_empty _ hs
    · exact (mark_ne_bad cnt_singleton (ZFSet.mem_singleton.mpr rfl) h'.1).elim
    · exact h'.2
    · exact (h'.1 rfl).elim
  -- the marked name is replaced by another name for the same relation
  have hgen (F₀ : ZFSet.{u}) (hF₀ : F₀ ∈ fsNicePreorders M.carrier) (hne : F₀ ≠ b)
      (α₀ : ZFSet.{u}) (hα₀ : α₀ ∈ aleph2In M.carrier)
      (h : ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
        ¬ FSBook.Always M hb hbf Ψ p F₀ hα ∧ ∃ K, IsGeneric (FSBook.before M hb hbf hα) K ∧
          fsEvalRel M.carrier F₀ (genericSet (FSBook.before M hb hbf hα) K) ≠ ∅) :
      ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
        Avoid.AlwaysCopy M hb hbf B F₀ (apply book α) hα := by
    obtain ⟨α, hα, hα₀α, hrα⟩ := hrh F₀ hF₀ α₀ hα₀
    obtain ⟨F₁, hF₁, hr₁, h'⟩ := hbP α hα
    obtain rfl := hri.2 _ _ _ hr₁ (hraw hα hrα)
    refine ⟨α, hα, hα₀α, h₃ hF₀ (apply_mem_codomain hbf hα) hα ?_⟩
    rcases h' with ⟨h', -⟩ | ⟨-, h' | ⟨-, h' | h'⟩⟩
    · exact ((h α hα hα₀α).1 ((h₁ hF₀ hα).mp h')).elim
    · obtain ⟨K, -, hK⟩ := (h α hα hα₀α).2
      exact (hK (h'.1 ▸ eval_bad)).elim
    · exact (hne h'.1).elim
    · exact h'.2
  intro F₀ hF₀ α₀ hα₀ h
  by_cases hne : F₀ = b
  · subst hne
    have he {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
        (hK : IsGeneric (FSBook.before M hb hbf hα) K) :=
      (hev cnt_pair (ZFSet.mem_pair.mpr (.inl rfl)) hα hK).trans
        (hev cnt_singleton (ZFSet.mem_singleton.mpr rfl) hα hK).symm
    obtain ⟨α, hα, hα₀α, hc⟩ := hgen (mark M.carrier {∅, {ZFSet.pair ∅ ∅}}) (mark_mem cnt_pair)
      mark_pair_ne α₀ hα₀ fun α hα hlt ↦ by
        obtain ⟨h1, K, hK, h2⟩ := h α hα hlt
        exact ⟨fun h' ↦ h1 fun K hK ↦ he hα hK ▸ h' K hK, K, hK, he hα hK ▸ h2⟩
    exact ⟨α, hα, hα₀α, fun K hK ↦ he hα hK ▸ hc K hK⟩
  · exact hgen F₀ hF₀ hne α₀ hα₀ h

end TopologyByExample.Forcing.Tower
