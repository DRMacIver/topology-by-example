/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoveredNodes.TwoSteps
public import TopologyByExample.Forcing.PnRows.SetNames
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.HechlerIteration.Book
import TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.HechlerSouslin.Book
import TopologyByExample.Forcing.HechlerQSet.Book
import TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.CoveredNodes.StageBook

/-!
# The property of centred families in the next stage

Let a stage `P` of a finite support iteration have the property of centred families. We show two
facts about the next stage.

* `hasCentred_next`: a criterion for the property if the iterand is given by a set of pairs.
* `exists_next_of_dense`: suppose that below each condition of `P` there is a condition `p` and an
  iterand which has a given first-order property below `p` and for which the next stage has the
  property of centred families. Then one iterand does this for all conditions. It follows the
  iterands for the members of a maximal antichain.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs

variable {M : CTM.{u}} {Nice : CTM.{u} → Prop} {α U : ZFSet.{u}}

/-- The restrictions and the last coordinates of a family of conditions of the next stage. The last
coordinate is the empty set if there is none. -/
private theorem exists_coordinates (B : Book M) (hα : α ∈ aleph2In M.carrier) {f : ZFSet.{u}}
    (hf : f ∈ M.carrier)
    (hff : ZFSet.IsFunc (aleph1In M.carrier) (B.poset (B.index_succ hα)).P f) :
    ∃ q ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) (B.poset (B.index_lt hα)).P q ∧
      ∃ s ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) s ∧
        ∀ i ∈ aleph1In M.carrier, apply q i = restrict (apply f i) α ∧
          (α ∈ dom (apply f i) → apply s i = apply (apply f i) α) ∧
            (α ∉ dom (apply f i) → apply s i = ∅) := by
  have hO := aleph1In_mem (M := M.carrier)
  have hi := B.index_succ hα
  have hαM := trans aleph2In_mem hα
  have hfi := isFunction_of_isFunc hff
  have hfp {i} (h : i ∈ aleph1In M.carrier) : ZFSet.pair i (apply f i) ∈ f :=
    pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ h)
  have hfm {i} (h : i ∈ aleph1In M.carrier) := apply_mem_codomain hff h
  have hPi := (B.poset hi).P_mem
  obtain ⟨q, hq, hqf, hqe⟩ := exists_selector_of_definable hO (B.poset (B.index_lt hα)).P_mem
    (P := fun i q ↦ ∃ c ∈ M.carrier, ZFSet.pair i c ∈ f ∧ q = restrict c α) (by zfdef)
      fun i h ↦ ⟨_, Book.restrict_mem_domain hi (B.index_lt hα)
        (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) (hfm h), _, trans hPi (hfm h), hfp h, rfl⟩
  obtain ⟨s, hs, hsf, hse⟩ := exists_selector_of_definable hO hO
    (P := fun i x ↦ ∃ c ∈ M.carrier, ZFSet.pair i c ∈ f ∧ (α ∈ dom c → ZFSet.pair α x ∈ c) ∧
      (α ∉ dom c → x = ∅)) (by zfdef) fun i h ↦ by
        by_cases hd : α ∈ dom (apply f i)
        · obtain ⟨h1, h2⟩ := Book.dom_apply hi (hfm h) hd
          exact ⟨_, h1, _, trans hPi (hfm h), hfp h, fun _ ↦ h2, fun h ↦ (h hd).elim⟩
        · exact ⟨∅, omega_subset_alephNatIn 1 (zfNat_mem_omega 0), _, trans hPi (hfm h), hfp h,
            fun h ↦ (hd h).elim, fun _ ↦ rfl⟩
  refine ⟨q, hq, hqf, s, hs, hsf, fun i h ↦ ?_⟩
  obtain ⟨c, -, hc, h1⟩ := hqe i h
  obtain ⟨c', -, hc', h2, h3⟩ := hse i h
  obtain rfl := apply_eq_of_mem hfi hc
  obtain rfl := apply_eq_of_mem hfi hc'
  exact ⟨h1, fun hd ↦ (apply_eq_of_mem ((mem_fsDomain (B.index_mem hi)).mp (hfm h)).2.2.1
    (h2 hd)).symm, h3⟩

/-- **Centred families in the next stage.** Let the iterand be given by the set `U` of pairs
`(q, (ξ, η))`. It is enough to consider families `(q i, s i)` such that no condition below `q i`
puts `(∅, s i)` into the relation. For these there must be a family of stronger conditions with an
uncountable subfamily in a model of the class such that for finitely many members a common lower
bound `p` and some `ζ` satisfy `(p, (ζ, s i)) ∈ U`. -/
theorem hasCentred_next (B : Book M) (hα : α ∈ aleph2In M.carrier)
    (hP : HasCentred M Nice (B.poset (B.index_lt hα))) (hU : U ∈ M.carrier)
    (hrel : ∀ K, IsGeneric (B.poset (B.index_lt hα)) K → ∀ z, z ∈ B.rel hα K ↔
      z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧ ∃ q ∈ K, ZFSet.pair q z ∈ U)
    (h : ∀ q ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) (B.poset (B.index_lt hα)).P q →
      ∀ s ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) s →
        ∀ I ∈ M.carrier, I ⊆ aleph1In M.carrier → IsCofinalAleph1In M.carrier I →
          (∀ i ∈ I, ∀ r, (B.poset (B.index_lt hα)).Le r (apply q i) →
            ZFSet.pair r (ZFSet.pair ∅ (apply s i)) ∉ U) →
          ∃ q' : ZFSet.{u} → ZFSet.{u}, ∃ N, Nice N ∧ ∃ J ∈ N.carrier, J ⊆ I ∧
            (∀ i ∈ J, (B.poset (B.index_lt hα)).Le (q' i) (apply q i)) ∧
            IsCofinalAleph1In N.carrier J ∧ ∀ F : Finset ZFSet.{u}, (∀ i ∈ F, i ∈ J) →
              ∃ ζ ∈ aleph1In M.carrier, ∃ p ∈ (B.poset (B.index_lt hα)).P, ∀ i ∈ F,
                (B.poset (B.index_lt hα)).Le p (q' i) ∧
                  ZFSet.pair p (ZFSet.pair ζ (apply s i)) ∈ U) :
    HasCentred M Nice (B.poset (B.index_succ hα)) := by
  classical
  intro f hf hff I hI hIO hIu
  let P := B.poset (B.index_lt hα)
  have hPM := P.P_mem
  have hle := P.le_mem
  have hO := aleph1In_mem (M := M.carrier)
  have h0 : ∅ ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  obtain ⟨q, hq, hqf, s, hs, hsf, he⟩ := exists_coordinates B hα hf hff
  have hqi := isFunction_of_isFunc hqf
  have hsi := isFunction_of_isFunc hsf
  have hqp {i} (h : i ∈ aleph1In M.carrier) : ZFSet.pair i (apply q i) ∈ q :=
    pair_apply_mem hqi ((dom_eq_of_isFunc hqf).symm ▸ h)
  have hsp {i} (h : i ∈ aleph1In M.carrier) : ZFSet.pair i (apply s i) ∈ s :=
    pair_apply_mem hsi ((dom_eq_of_isFunc hsf).symm ▸ h)
  -- lower bounds in the next stage
  have hlow (F : Finset ZFSet.{u}) (hF : ∀ i ∈ F, i ∈ aleph1In M.carrier) {p ζ}
      (hp : p ∈ P.P) (hζ : ζ ∈ aleph1In M.carrier) (h : ∀ i ∈ F, P.Le p (apply q i) ∧
        ∃ r, P.Le p r ∧ ZFSet.pair r (ZFSet.pair ζ (apply s i)) ∈ U) :
      ∃ c ∈ (B.poset (B.index_succ hα)).P, ∀ i ∈ F,
        (B.poset (B.index_succ hα)).Le c (apply f i) := by
    obtain ⟨K, hK, hpK⟩ := exists_generic M P hp
    obtain ⟨c, hc, h'⟩ := B.exists_lower hα hK hζ (F.image (apply f)) fun c hc ↦ by
      obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hc
      obtain ⟨h1, h2, h3⟩ := he i (hF i hi)
      obtain ⟨h4, r, hr, hrU⟩ := h i hi
      refine ⟨apply_mem_codomain hff (hF i hi), h1 ▸ hK.upward hpK h4.mem_right h4, fun hd ↦ ?_⟩
      rw [hrel K hK, ← h2 hd]
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hζ, apply_mem_codomain hsf (hF i hi)⟩, r,
        hK.upward hpK hr.mem_right hr, hrU⟩
    exact ⟨c, hc, fun i hi ↦ h' _ (Finset.mem_image_of_mem _ hi)⟩
  -- the family for which the last coordinate can be made trivial
  let T (i r : ZFSet.{u}) : Prop := ∃ p ∈ M.carrier, ∃ x ∈ M.carrier, ZFSet.pair i p ∈ q ∧
    ZFSet.pair i x ∈ s ∧ ZFSet.pair r p ∈ P.le ∧ ZFSet.pair r (ZFSet.pair ∅ x) ∈ U
  have hTd : Definable2 M.carrier T := by unfold T; zfdef
  have hT {i r} (h : i ∈ aleph1In M.carrier) : T i r ↔ P.Le r (apply q i) ∧
      ZFSet.pair r (ZFSet.pair ∅ (apply s i)) ∈ U := by
    constructor
    · rintro ⟨p, -, x, -, h1, h2, h3, h4⟩
      rw [apply_eq_of_mem hqi h1, apply_eq_of_mem hsi h2]
      exact ⟨h3, h4⟩
    · rintro ⟨h1, h2⟩
      exact ⟨_, trans hPM (apply_mem_codomain hqf h), _, trans hO (apply_mem_codomain hsf h),
        hqp h, hsp h, h1, h2⟩
  let I₀ := ZFSet.sep (fun i ↦ ∃ r ∈ P.P, T i r) I
  have hI₀ : I₀ ∈ M.carrier := sep_mem_of_definable (by zfdef [hTd]) hI
  by_cases hu : IsCofinalAleph1In M.carrier I₀
  · obtain ⟨q', hq', hqf', hqe⟩ := exists_selector_of_definable hO hPM
      (P := fun i r ↦ i ∈ I₀ → T i r) (by zfdef [hTd]) fun i _ ↦ by
        by_cases hi : i ∈ I₀
        · obtain ⟨-, r, hr, h⟩ := ZFSet.mem_sep.mp hi
          exact ⟨r, hr, fun _ ↦ h⟩
        · exact ⟨_, P.one_mem_P, fun h ↦ (hi h).elim⟩
    have hIO' : I₀ ⊆ aleph1In M.carrier := fun i hi ↦ hIO (ZFSet.mem_sep.mp hi).1
    obtain ⟨N, hN, J, hJ, hJI, hJu, h⟩ := hP q' hq' hqf' I₀ hI₀ hIO' hu
    refine ⟨N, hN, J, hJ, fun i hi ↦ (ZFSet.mem_sep.mp (hJI hi)).1, hJu, fun F hF ↦ ?_⟩
    obtain ⟨p, hp, h⟩ := h F hF
    refine hlow F (fun i hi ↦ hIO' (hJI (hF i hi))) hp h0 fun i hi ↦ ?_
    have hi' := hJI (hF i hi)
    obtain ⟨h1, h2⟩ := (hT (hIO' hi')).mp (hqe i (hIO' hi') hi')
    exact ⟨P.le_trans (h i hi) h1, _, h i hi, h2⟩
  · let I₁ := ZFSet.sep (fun i ↦ ∀ r ∈ P.P, ¬ T i r) I
    have hI₁ : I₁ ∈ M.carrier := sep_mem_of_definable (by zfdef [hTd]) hI
    have hI₁O : I₁ ⊆ aleph1In M.carrier := fun i hi ↦ hIO (ZFSet.mem_sep.mp hi).1
    have hu₁ : IsCofinalAleph1In M.carrier I₁ := by
      obtain ⟨j, -, hj⟩ := hIu.exists_of_finite hIO (Finset.univ : Finset Bool)
        (fun b ↦ if b then I₀ else I₁) fun i hi ↦ by
          by_cases h : ∃ r ∈ P.P, T i r
          · exact ⟨true, Finset.mem_univ _, (ZFSet.mem_sep.mpr ⟨hi, h⟩ : i ∈ I₀)⟩
          · push Not at h
            exact ⟨false, Finset.mem_univ _, (ZFSet.mem_sep.mpr ⟨hi, h⟩ : i ∈ I₁)⟩
      cases j
      exacts [hj, (hu hj).elim]
    obtain ⟨q', N, hN, J, hJ, hJI, hqq, hJu, h⟩ := h q hq hqf s hs hsf I₁ hI₁ hI₁O hu₁
      fun i hi r hr hrU ↦ (ZFSet.mem_sep.mp hi).2 r hr.mem_left ((hT (hI₁O hi)).mpr ⟨hr, hrU⟩)
    refine ⟨N, hN, J, hJ, fun i hi ↦ (ZFSet.mem_sep.mp (hJI hi)).1, hJu, fun F hF ↦ ?_⟩
    obtain ⟨ζ, hζ, p, hp, h⟩ := h F hF
    exact hlow F (fun i hi ↦ hI₁O (hJI (hF i hi))) hp hζ fun i hi ↦
      ⟨P.le_trans (h i hi).1 (hqq i (hF i hi)), p, P.le_refl p hp, (h i hi).2⟩

/-- A statement about two named relations holds in an extension if and only if it is forced by a
condition in the generic filter. -/
private theorem loc_truth (B : Book M) (hα : α ∈ aleph2In M.carrier)
    {Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} {θ : ZFFormula}
    (hθ : ∀ T : Set ZFSet.{u}, IsTransitiveClass T →
      ∀ F ∈ T, ∀ F₀ ∈ T, ∀ G ∈ T, ∀ O ∈ T, ∀ c ∈ T, ZFSet.pair F₀ c ∈ T → ∀ R ∈ T, ∀ S ∈ T,
        (∀ z, z ∈ R ↔ (∃ a ∈ O, ∃ b ∈ O, z = ZFSet.pair a b) ∧
          ∃ A ∈ ran F, ZFSet.pair z A ∈ F ∧ ∃ t ∈ A, t ∈ G) →
        (∀ z, z ∈ S ↔ (∃ a ∈ O, ∃ b ∈ O, z = ZFSet.pair a b) ∧
          ∃ A ∈ ran F₀, ZFSet.pair z A ∈ F₀ ∧ ∃ t ∈ A, t ∈ G) →
        (Realize T θ (FSBook.env' F G O (ZFSet.pair F₀ c)) ↔ Θ T (Avoid.env R S O c)))
    {c F₀ F : ZFSet.{u}} (hc : c ∈ M.carrier) (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
    (hF : F ∈ fsNicePreorders M.carrier) (K : Set ZFSet.{u})
    (hK : IsGeneric (B.poset (B.index_lt hα)) K) :
    Θ (M.extend _ hK).carrier (Avoid.env (B.listed (B.index_lt hα) F K)
      (B.listed (B.index_lt hα) F₀ K) (aleph1In M.carrier) c) ↔
        ∃ q ∈ K, FSBook.Loc M.carrier θ (ZFSet.pair F₀ c) α (fsIterLe M.carrier B.f α) q F := by
  let P := B.poset (B.index_lt hα)
  have hNM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  have hp₀ : ZFSet.pair F₀ c ∈ M.carrier := pair_mem (trans hNM hF₀) hc
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hG : genericSet P K ∈ (M.extend _ hK).carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  have hE {F : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) :=
    fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hs hF hG
  refine (hθ _ (trans (M := (M.extend _ hK).carrier)) _ (hs (trans hNM hF)) F₀
    (hs (trans hNM hF₀)) _ hG _ (hs aleph1In_mem) c (hs hc) (hs hp₀) _ (hE hF) _ (hE hF₀)
      (FSBook.mem_evalRel_iff hF) (FSBook.mem_evalRel_iff hF₀)).symm.trans ?_
  refine (FSBook.realize_iff M B.mem B.func hα θ hp₀ (trans hNM hF) hK).trans ?_
  exact exists_congr fun q ↦ and_congr_right fun hq ↦ ⟨fun h ↦ ⟨hα, h⟩, fun h ↦ h.2⟩

/-- **Iterands along a maximal antichain.** If below each condition of the present stage there is a
condition `p` and an iterand which is as required below `p`, and for which the next stage has the
property of centred families, then there is an iterand which is as required below all conditions and
for which the next stage has the property. -/
theorem exists_next_of_dense {Ch : ZFSet.{u} → ZFSet.{u} → Prop} (hCh : Definable2 M.carrier Ch)
    (hChP : ∀ P : ForcingPoset M.carrier, Ch P.P P.le ↔ HasCentred M Nice P) (B : Book M)
    (hα : α ∈ aleph2In M.carrier) {Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hΘ : PureFormula Θ) {c F₀ : ZFSet.{u}} (hc : c ∈ M.carrier)
    (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
    (h : ∀ p ∈ (B.poset (B.index_lt hα)).P, ∃ p', (B.poset (B.index_lt hα)).Le p' p ∧
      ∃ B' : Book M, (∀ β ∈ α, apply B'.f β = apply B.f β) ∧ B'.Good α ∧
        (∀ K, ∀ hK : IsGeneric (B'.poset (B'.index_lt hα)) K, p' ∈ K → Θ (M.extend _ hK).carrier
          (Avoid.env (B'.rel hα K) (B'.listed (B'.index_lt hα) F₀ K) (aleph1In M.carrier) c)) ∧
        HasCentred M Nice (B'.poset (B'.index_succ hα))) :
    ∃ B' : Book M, (∀ β ∈ α, apply B'.f β = apply B.f β) ∧ B'.Good α ∧
      (∀ K, ∀ hK : IsGeneric (B'.poset (B'.index_lt hα)) K, Θ (M.extend _ hK).carrier
        (Avoid.env (B'.rel hα K) (B'.listed (B'.index_lt hα) F₀ K) (aleph1In M.carrier) c)) ∧
      HasCentred M Nice (B'.poset (B'.index_succ hα)) := by
  classical
  obtain ⟨θ, hθ⟩ := FSBook.exists_formula_pair hΘ
  obtain ⟨I, hI, hIB⟩ := Book.exists_definable_next hCh
  obtain ⟨R, hR, hRG⟩ := Book.exists_good M
  let P := B.poset (B.index_lt hα)
  have hPM := P.P_mem
  have hle := P.le_mem
  have hαM := trans aleph2In_mem hα
  have hO := aleph1In_mem (M := M.carrier)
  have hNM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  have hp₀ : ZFSet.pair F₀ c ∈ M.carrier := pair_mem (trans hNM hF₀) hc
  have htruth {F : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) :=
    loc_truth B hα hθ hc hF₀ hF
  -- the pairs of a condition and an iterand which are as required
  let W (q F : ZFSet.{u}) : Prop := (FSBook.Loc M.carrier θ (ZFSet.pair F₀ c) α
    (fsIterLe M.carrier B.f α) q F ∧ R α (fsIterLe M.carrier B.f α) F) ∧
      I α (fsIterLe M.carrier B.f α) F
  have hL : Definable2 M.carrier fun q F ↦ FSBook.Loc M.carrier θ (ZFSet.pair F₀ c) α
      (fsIterLe M.carrier B.f α) q F :=
    (((FSBook.definable_loc θ hp₀ 0 1 2 3).spec hαM).spec hle).of_iff fun _ _ ↦ Iff.rfl
  have hWd : Definable2 M.carrier W := by
    have hle : fsIterLe M.carrier B.f α ∈ M.carrier := hle
    unfold W
    zfdef [hL, hR, hI]
  let D := ZFSet.sep (fun q ↦ ∃ F ∈ fsNicePreorders M.carrier, W q F) P.P
  have hD : D ∈ M.carrier := sep_mem_of_definable (by zfdef [hWd]) hPM
  have hDd (p) (hp : p ∈ P.P) : ∃ d ∈ D, P.Le d p := by
    obtain ⟨p', hp', B', hB, hg, h1, h2⟩ := h p hp
    have hF := Book.name_mem (B := B') hα
    have hle := Book.fsIterLe_congr (B.index_lt hα) hB
    have hPe : B'.poset (B'.index_lt hα) = P := Book.poset_congr (B.index_lt hα) hB
    obtain ⟨K, hK, hpK⟩ := exists_generic M P hp'.mem_left
    have h1 : Θ (M.extend _ hK).carrier (Avoid.env (B.listed (B.index_lt hα) (apply B'.f α) K)
        (B.listed (B.index_lt hα) F₀ K) (aleph1In M.carrier) c) := by
      have h1 := h1 K (hPe.symm ▸ hK) hpK
      unfold Book.rel Book.listed at h1
      unfold Book.listed
      simp only [hPe] at h1
      exact h1
    obtain ⟨q, hq, hL⟩ := (htruth hF K hK).mp h1
    obtain ⟨r, hr, hrp, hrq⟩ := hK.directed hpK hq
    refine ⟨r, ZFSet.mem_sep.mpr ⟨hK.subset hr, _, hF, ⟨⟨hα, FSBook.mono M B.mem B.func hα
      (trans hNM hF) hp₀ hrq hL.2⟩, hle ▸ (hRG α hα _ _ hF).mpr hg⟩, ?_⟩, P.le_trans hrp hp'⟩
    exact hle ▸ (hIB B' α hα).mpr ((hChP _).mpr h2)
  obtain ⟨A, hA, hAD, hAm⟩ := exists_max_antichain_in_subset P hD ZFSet.sep_subset
  obtain ⟨hAM, hAa⟩ := (mem_antichainsIn P).mp hA
  have hAmax (v) (hv : v ∈ P.P) : ∃ q ∈ A, P.Compat v q := by
    obtain ⟨d, hd, hdv⟩ := hDd v hv
    obtain ⟨q, hqA, w, hw, hwd, hwq⟩ := hAm d hd
    exact ⟨q, hqA, w, hw, P.le_trans hwd hdv, hwq⟩
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hAM hNM hWd fun q hq ↦
    (ZFSet.mem_sep.mp (hAD hq)).2
  obtain ⟨F, hF, hgl⟩ := FSBook.glue M B.mem B.func hα hA hAmax hg hgf
  have hglue {K} (hK : IsGeneric P K) {a} (ha : a ∈ A) (haK : a ∈ K) :
      B.listed (B.index_lt hα) F K = B.listed (B.index_lt hα) (apply g a) K := by
    obtain ⟨q, hqK, hqA, he⟩ := hgl K hK
    obtain rfl : q = a := by
      by_contra hne
      obtain ⟨r, hr, h1, h2⟩ := hK.directed hqK haK
      exact hAa.2 q hqA a ha hne ⟨r, hK.subset hr, h1, h2⟩
    exact he
  have hAK {K} (hK : IsGeneric P K) : ∃ a ∈ A, a ∈ K := by
    obtain ⟨q, hqK, hqA, -⟩ := hgl K hK
    exact ⟨q, hqA, hqK⟩
  -- the iteration for one name
  have hup {F} (hF : F ∈ fsNicePreorders M.carrier) : ∃ B' : Book M,
      (∀ β ∈ α, apply B'.f β = apply B.f β) ∧ apply B'.f α = F ∧
        B'.poset (B'.index_lt hα) = P ∧ fsIterLe M.carrier B'.f α = fsIterLe M.carrier B.f α ∧
          ∀ K, B'.rel hα K = B.listed (B.index_lt hα) F K := by
    obtain ⟨B', h1, h2⟩ := B.exists_update hα hF
    have hPe : B'.poset (B'.index_lt hα) = P := Book.poset_congr (B.index_lt hα) h1
    refine ⟨B', h1, h2, hPe, Book.fsIterLe_congr (B.index_lt hα) h1, fun K ↦ ?_⟩
    unfold Book.rel Book.listed
    rw [h2, hPe]
  -- the iterations for the members of the antichain
  have hup' (a) (ha : a ∈ A) : ∃ B' : Book M, (∀ β ∈ α, apply B'.f β = apply B.f β) ∧
      apply B'.f α = apply g a ∧ B'.poset (B'.index_lt hα) = P ∧
        fsIterLe M.carrier B'.f α = fsIterLe M.carrier B.f α ∧
          (∀ K, B'.rel hα K = B.listed (B.index_lt hα) (apply g a) K) ∧ B'.Good α ∧
            HasCentred M Nice (B'.poset (B'.index_succ hα)) := by
    have hga := apply_mem_codomain hgf ha
    obtain ⟨B', h1, h2, h3, h4, h5⟩ := hup hga
    obtain ⟨⟨-, h6⟩, h7⟩ := hgs a ha
    refine ⟨B', h1, h2, h3, h4, h5, ?_, (hChP _).mp ((hIB B' α hα).mp ?_)⟩
    · unfold Book.Good
      rw [h2, h4]
      exact (hRG α hα _ _ hga).mp h6
    · rwa [h2, h4]
  obtain ⟨B₁, hB, hB₁F, hPe, hle₁, hrel⟩ := hup hF
  have hgood : B₁.Good α := (B₁.good_iff hα).mpr fun K hK ↦ by
    have hK' : IsGeneric P K := hPe ▸ hK
    obtain ⟨a, ha, haK⟩ := hAK hK'
    obtain ⟨B', -, -, hPe', -, hrel', hg', -⟩ := hup' a ha
    have h := (B'.good_iff hα).mp hg' K (hPe'.symm ▸ hK')
    rw [hrel'] at h
    rw [hrel, hglue hK' ha haK]
    exact h
  refine ⟨B₁, hB, hgood, fun K hK ↦ ?_, ?_⟩
  · have hK' : IsGeneric P K := hPe ▸ hK
    obtain ⟨a, ha, haK⟩ := hAK hK'
    have h := (htruth (apply_mem_codomain hgf ha) K hK').mpr ⟨a, haK, (hgs a ha).1.1⟩
    rw [← hglue hK' ha haK, ← hrel] at h
    unfold Book.listed at h ⊢
    simp only [hPe]
    exact h
  intro f hf hff J₀ hJ₀ hJ₀O hJ₀u
  let Q := B₁.poset (B₁.index_succ hα)
  have hQM := Q.P_mem
  have hQle := Q.le_mem
  have hi := B.index_lt hα
  have hs' := B₁.index_succ hα
  have hαs : α ⊆ insert α α := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have h0 : ∅ ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hfi := isFunction_of_isFunc hff
  have hAP : A ⊆ Q.P := fun a ha ↦ Book.domain_mono hs' hi hαs (hAa.1 ha)
  have hself (a) (ha : a ∈ A) : restrict a α = a :=
    restrict_eq_self_of_mem_fsDomain hαM (hAa.1 ha)
  -- each condition has an extension below a member of the antichain
  have hbelow (d) (hd : d ∈ Q.P) : ∃ a ∈ A, ∃ d' ∈ Q.P, Q.Le d' d ∧ Q.Le d' a := by
    have hr : restrict d α ∈ P.P := Book.restrict_mem_domain hs' hi hαs hd
    obtain ⟨a, ha, w, hw, hwd, hwa⟩ := hAmax _ hr
    obtain ⟨K, hK, hwK⟩ := exists_generic M P hw
    have hK₁ : IsGeneric (B₁.poset (B₁.index_lt hα)) K := hPe.symm ▸ hK
    have hcc := (B₁.good_iff hα).mp hgood K hK₁
    have hζ : ∃ ζ ∈ aleph1In M.carrier, α ∈ dom d →
        ZFSet.pair ζ (apply d α) ∈ B₁.rel hα K := by
      by_cases hαd : α ∈ dom d
      · have h1 := (Book.dom_apply hs' hd hαd).1
        exact ⟨_, h1, fun _ ↦ hcc.refl _ h1⟩
      · exact ⟨∅, h0, fun h ↦ (hαd h).elim⟩
    obtain ⟨ζ, hζ, hζd⟩ := hζ
    obtain ⟨d', hd', h'⟩ := B₁.exists_lower hα hK₁ hζ {d, a} fun c hc ↦ by
      rcases Finset.mem_insert.mp hc with rfl | hc
      · exact ⟨hd, hK.upward hwK hr hwd, hζd⟩
      · obtain rfl := Finset.mem_singleton.mp hc
        refine ⟨hAP ha, (hself c ha).symm ▸ hK.upward hwK (hAa.1 ha) hwa, fun h ↦ ?_⟩
        exact (ZFSet.mem_irrefl α (((mem_fsDomain_iff_dom_subset hαM aleph2In_mem
          (B.index_subset hi)).mp (hAa.1 ha)).2 h)).elim
    exact ⟨a, ha, d', hd', h' _ (by simp), h' _ (by simp)⟩
  let T (i a : ZFSet.{u}) : Prop := ∃ d ∈ M.carrier, ZFSet.pair i d ∈ f ∧ ∃ d' ∈ Q.P,
    ZFSet.pair d' d ∈ Q.le ∧ ZFSet.pair d' a ∈ Q.le
  have hTd : Definable2 M.carrier T := by unfold T; zfdef
  have hAc : IsCountableIn M.carrier A := fsIter_hasCCC M B.mem B.func _ hi A hAM hAa
  obtain ⟨a, ha, hau⟩ := hJ₀u.exists_fibre hJ₀ hJ₀O hAM hAc hTd fun i hiJ ↦ by
    have hdQ := apply_mem_codomain hff (hJ₀O hiJ)
    obtain ⟨a, ha, d', hd', h1, h2⟩ := hbelow _ hdQ
    exact ⟨a, ha, _, trans hQM hdQ, pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hJ₀O hiJ),
      d', hd', h1, h2⟩
  have haM := trans hAM ha
  have hJ₁ : ZFSet.sep (fun i ↦ T i a) J₀ ∈ M.carrier := sep_mem_of_definable (by zfdef [hTd]) hJ₀
  set J₁ := ZFSet.sep (fun i ↦ T i a) J₀ with hJ₁e
  have hJ₁O : J₁ ⊆ aleph1In M.carrier := fun i h ↦ hJ₀O (ZFSet.mem_sep.mp h).1
  obtain ⟨f', hf', hff', hfe⟩ := exists_selector_of_definable hO hQM
    (P := fun i d' ↦ i ∈ J₁ → ∃ d ∈ M.carrier, ZFSet.pair i d ∈ f ∧ ZFSet.pair d' d ∈ Q.le ∧
      ZFSet.pair d' a ∈ Q.le) (by zfdef) fun i _ ↦ by
        by_cases h : i ∈ J₁
        · obtain ⟨-, d, hd, hdf, d', hd', h1⟩ := ZFSet.mem_sep.mp h
          exact ⟨d', hd', fun _ ↦ ⟨d, hd, hdf, h1⟩⟩
        · exact ⟨_, Q.one_mem_P, fun h' ↦ (h h').elim⟩
  have hfe {i} (h : i ∈ J₁) : Q.Le (apply f' i) (apply f i) ∧ Q.Le (apply f' i) a := by
    obtain ⟨d, -, hdf, h1⟩ := hfe i (hJ₁O h) h
    rwa [apply_eq_of_mem hfi hdf]
  obtain ⟨B', -, hB'F, hPe', hle', hrel', hg', hc'⟩ := hup' a ha
  obtain ⟨N, hN, J, hJ, hJJ, hJu, h⟩ := hc' f' hf' hff' J₁ hJ₁ hJ₁O hau
  refine ⟨N, hN, J, hJ, fun i hi ↦ (ZFSet.mem_sep.mp (hJJ hi)).1, hJu, fun E hE ↦ ?_⟩
  obtain ⟨p, hp, h⟩ := h E hE
  refine ⟨p, hp, fun i hiE ↦ Q.le_trans ?_ (hfe (hJJ (hE i hiE))).1⟩
  -- the two orders agree below the member of the antichain
  have hda := (hfe (hJJ (hE i hiE))).2
  obtain ⟨h1, h2, h3, h4, h5⟩ := (Book.pair_mem_succ_iff B' hα).mp (h i hiE)
  refine (Book.pair_mem_succ_iff B₁ hα).mpr ⟨h1, h2, h3, ?_, fun hd _ ↦ ?_⟩
  · rw [hle₁, ← hle']
    exact h4
  have h5 := h5 hd hg'
  have hx := (Book.dom_apply hs' h1 (h3 hd)).1
  have hy := (Book.dom_apply hs' h2 hd).1
  have hpr : restrict p α ∈ P.P := Book.restrict_mem_domain hs' hi hαs h1
  have hpa : P.Le (restrict p α) a := by
    have h6 := fsIter_le_restrict hs' (B₁.index_lt hα) hαs hda
    rw [hself a ha, hle₁] at h6
    rw [hle'] at h4
    exact P.le_trans h4 h6
  rw [hle₁, hB₁F]
  rw [hle', hB'F] at h5
  refine (fsNameMem_iff_forall_generic M B.mem B.func hi hF hpr hx hy).mpr fun K hK hpK ↦ ?_
  have h7 := (fsNameMem_iff_forall_generic M B.mem B.func hi (apply_mem_codomain hgf ha) hpr hx
    hy).mp h5 K hK hpK
  have h8 := hglue hK ha (hK.upward hpK (hAa.1 ha) hpa)
  unfold Book.listed at h8
  exact h8 ▸ h7

assert_standard_axioms hasCentred_next
assert_standard_axioms exists_next_of_dense

end TopologyByExample.Forcing.PnRows
