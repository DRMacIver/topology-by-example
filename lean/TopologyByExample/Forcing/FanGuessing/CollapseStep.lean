/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.FanGuessing.Predictive
public import TopologyByExample.Forcing.FanGuessing.SouslinStep
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer020
import TopologyByExample.Forcing.Layer027
import TopologyByExample.Forcing.MillerModels.CollapseReflection
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.FanGuessing.Internal
import all TopologyByExample.Forcing.FanGuessing.Iteration

/-!
# The fan guessing principle after a collapse

Let `W` be a predictive extension with `𝔠 = ℵ₂`, and collapse the power set of `ω₁` to `ω₂` by
conditions of size at most `ℵ₁`. A task of the extension is a new set, but there are only `ℵ₂`
countable histories. So by the reflection theorem for the collapse it suffices to consider tasks of
`W`: a sequence of guesses uses only `ℵ₁` values of the task, and a single condition decides them.

With the result for Souslin trees this shows that the last step of the constructions of the
universe profiles gives the fan guessing principle over a predictive extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Capturing

open TransitiveModel Runs PartitionForcing IndependentSplitting

section Ground

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]

/-- The bounded relations on `o`. -/
private noncomputable def bounded (W : Set ZFSet.{u}) [TransitiveModel W] (o : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ β ∈ o, ∀ z ∈ t, ∃ ξ ∈ β, ∃ η ∈ β, z = ZFSet.pair ξ η)
    (powersetIn W (ZFSet.prod o o))

private theorem bounded_mem {o : ZFSet.{u}} (ho : o ∈ W) : bounded W o ∈ W :=
  sep_mem_of_definable (by zfdef) (powersetIn_mem (prod_mem ho ho))

/-- If `𝔠 = ℵ₂`, then there are at most `ℵ₂` bounded relations on `ω₁`. -/
private theorem bounded_small
    (hc : HasInjectionIn W (powersetIn W ZFSet.omega) (aleph2In W)) :
    HasInjectionIn W (bounded W (aleph1In W)) (aleph2In W) := by
  have h1 : aleph1In W ∈ W := aleph1In_mem
  have h2 : aleph2In W ∈ W := aleph2In_mem
  have hw : ZFSet.omega.{u} ∈ W := omega_mem
  have hoo := prod_mem h1 h1
  have hP := powersetIn_mem hoo
  have hPP := powersetIn_mem hP
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable
    (P := fun β X ↦ ∀ t ∈ powersetIn W (ZFSet.prod (aleph1In W) (aleph1In W)), t ∈ X ↔
      ∀ z ∈ t, ∃ ξ ∈ β, ∃ η ∈ β, z = ZFSet.pair ξ η) h1 hPP (by zfdef) fun β hβ ↦ by
        have hβW := trans h1 hβ
        exact ⟨ZFSet.sep (fun t ↦ ∀ z ∈ t, ∃ ξ ∈ β, ∃ η ∈ β, z = ZFSet.pair ξ η) _,
          (mem_powersetIn hP).mpr ⟨sep_mem_of_definable (by zfdef) hP, ZFSet.sep_subset⟩,
          fun t ht ↦ ZFSet.mem_sep.trans (and_iff_right ht)⟩
  have h12 : HasInjectionIn W (aleph1In W) (aleph2In W) :=
    hasInjectionIn_of_subset h1
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)
  have hU := hasInjectionIn_sUnion_of_indexed_card h2 isCardinalIn_aleph2In
    omega_subset_aleph2In h1 h12 hf (isFunction_of_isFunc hff) (dom_eq_of_isFunc hff)
    fun β hβ ↦ by
      have hβW := trans h1 hβ
      have hX := ((mem_powersetIn hP).mp (apply_mem_codomain hff hβ))
      have hββ := prod_mem hβW hβW
      have hβc := isCountableIn_of_mem_aleph1In hβ
      refine hasInjectionIn_trans hX.1 (powersetIn_mem hββ) h2
        (hasInjectionIn_of_subset hX.1 fun t ht ↦ ?_)
        (hasInjectionIn_trans (powersetIn_mem hββ) (powersetIn_mem hw) h2
          (hasInjectionIn_powersetIn_of_hasInjectionIn hββ hw
            (isCountableIn_prod hβW hβW hβc hβc)) hc)
      have h := (hfs β hβ t (hX.2 ht)).mp ht
      refine (mem_powersetIn hββ).mpr ⟨trans hP (hX.2 ht), fun z hz ↦ ?_⟩
      obtain ⟨ξ, hξ, η, hη, rfl⟩ := h z hz
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩
  have hb := bounded_mem h1
  refine hasInjectionIn_trans hb (sUnion_mem (ran_mem hf)) h2
    (hasInjectionIn_of_subset hb fun t ht ↦ ?_) hU
  obtain ⟨ht, β, hβ, h⟩ := ZFSet.mem_sep.mp ht
  exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨β, pair_apply_mem (isFunction_of_isFunc hff)
    ((dom_eq_of_isFunc hff).symm ▸ hβ)⟩, (hfs β hβ t ht).mpr h⟩

/-- The function `T` gives correct guesses for the tasks which `K` assigns to its restrictions. -/
private def Works (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W]
    (A B K T : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (aleph1In V) (aleph1In V) T ∧
  (∀ δ ∈ aleph1In V, ∃ q ∈ powersetIn W (codeSet V), ZFSet.pair (restrict T δ) q ∈ K) ∧
  ∀ f ∈ powersetIn W (aleph1In V), ∀ x ∈ powersetIn W (aleph1In V),
    ∀ E ∈ powersetIn W (aleph1In V), PureDelta0.ClubAt (aleph1In V) E → ∃ δ ∈ E, δ ≠ ∅ ∧
      ∃ ζ ∈ aleph1In V, ZFSet.pair δ ζ ∈ T ∧ ∀ q ∈ powersetIn W (codeSet V),
        ZFSet.pair (restrict T δ) q ∈ K → ∃ a ∈ W, ∃ b ∈ W, CutAt f δ a ∧ CutAt x δ b ∧
          TupleRel W [ZFSet.omega, aleph1In V, A, B] (ZFSet.pair δ (ZFSet.pair (restrict T δ)
            (ZFSet.pair q (ZFSet.pair a (ZFSet.pair b ζ)))))

private theorem cut_eq {f δ a : ZFSet.{u}} (h : CutAt f δ a) : a = f ∩ δ := by
  ext ξ
  rw [ZFSet.mem_inter]
  exact ⟨fun hξ ↦ ⟨(h.2 ξ (h.1 hξ)).mp hξ, h.1 hξ⟩, fun hξ ↦ (h.2 ξ hξ.2).mpr hξ.1⟩

private theorem cutAt_inter {f δ : ZFSet.{u}} : CutAt f δ (f ∩ δ) :=
  ⟨fun _ h ↦ (ZFSet.mem_inter.mp h).2, fun _ hξ ↦ ZFSet.mem_inter.trans (and_iff_left hξ)⟩

private theorem restrict_mem_bounded {T δ : ZFSet.{u}} (ho : aleph1In V ∈ W) (hT : T ∈ W)
    (he : aleph1In W = aleph1In V) (hTf : ZFSet.IsFunc (aleph1In V) (aleph1In V) T)
    (hδ : δ ∈ aleph1In V) : restrict T δ ∈ bounded W (aleph1In V) := by
  have hδo := isOrdinal_aleph1In.isTransitive _ hδ
  have hδW := trans ho hδ
  obtain ⟨β, hβ, h⟩ := exists_countable_bound (N := W) hδW
    (isCountableIn_of_mem_aleph1In (he ▸ hδ)) (R := fun ξ η ↦ ZFSet.pair ξ η ∈ T) (by zfdef)
    fun ξ hξ ↦ by
      obtain ⟨η, hη, -⟩ := hTf.2 ξ (hδo hξ)
      exact ⟨η, he ▸ (ZFSet.pair_mem_prod.mp (hTf.1 hη)).2, hη⟩
  refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn (prod_mem ho ho)).mpr ⟨restrict_mem hT hδW,
    fun z hz ↦ hTf.1 (mem_restrict.mp hz).1⟩, _,
      he ▸ union_mem_aleph1In (he ▸ hδ) hβ, fun z hz ↦ ?_⟩
  obtain ⟨hz, ξ, hξ, η, rfl⟩ := mem_restrict.mp hz
  obtain ⟨η', hη', h'⟩ := h ξ hξ
  obtain rfl := (hTf.2 ξ (hδo hξ)).unique h' hz
  exact ⟨ξ, ZFSet.mem_union.mpr (.inl hξ), η', ZFSet.mem_union.mpr (.inr hη'), rfl⟩

/-- Below the collapse there is a sequence of guesses which works for `ℵ₁` values of a relation
which assigns a task to each history. -/
private theorem PredictiveExtension.exists_works (h : PredictiveExtension V W) {A B : ZFSet.{u}}
    (hAB : IsGuessTable V A B) {R : ZFSet.{u}} (hR : R ∈ W)
    (hRt : ∀ t ∈ bounded W (aleph1In V), ∃ q ∈ powersetIn W (codeSet V), ZFSet.pair t q ∈ R) :
    ∃ K ∈ W, K ⊆ R ∧ HasInjectionIn W K (aleph1In V) ∧ ∃ T ∈ W, Works V W A B K T := by
  have hoV : aleph1In V ∈ V := aleph1In_mem
  have hoW := h.subset hoV
  have hCW := h.subset (codeSet_mem (V := V))
  have hP := powersetIn_mem hCW
  have hI := bounded_mem hoW
  obtain ⟨g, hg, hgf, hgR⟩ := exists_selector_of_definable
    (P := fun t q ↦ ZFSet.pair t q ∈ R) hI hP (by zfdef) hRt
  have hgi {t : ZFSet.{u}} (ht : t ∈ bounded W (aleph1In V)) : ZFSet.pair t (apply g t) ∈ g :=
    pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ ht)
  let F := ZFSet.pairSep (fun t y ↦ ∃ q ∈ powersetIn W (codeSet V), ZFSet.pair t q ∈ g ∧ y ∈ q)
    (bounded W (aleph1In V)) (codeSet V)
  have hF : F ∈ W := pairSep_mem (by zfdef) hI hCW
  have hFg {t : ZFSet.{u}} (ht : t ∈ bounded W (aleph1In V)) :
      section_ F (codeSet V) t = apply g t := by
    have hq := apply_mem_codomain hgf ht
    ext y
    rw [section_, ZFSet.mem_sep, ZFSet.mem_pairSep]
    constructor
    · rintro ⟨-, t', -, y', -, he, q, -, hq, hy⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rwa [apply_eq_of_mem (isFunction_of_isFunc hgf) hq]
    · intro hy
      have hyC := ((mem_powersetIn hCW).mp hq).2 hy
      exact ⟨hyC, t, ht, y, hyC, rfl, _, hq, hgi ht, hy⟩
  obtain ⟨T, hTW, hTf, hpred⟩ := h.predicts _ codeSet_mem codeSet_small F hF _
    guessRel_isFirstOrder [ZFSet.omega, aleph1In V, A, B] (by
      intro p hp
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
      rcases hp with rfl | rfl | rfl | rfl
      exacts [omega_mem, hoV, hAB.left_mem, hAB.right_mem])
    fun δ hδ _ t ht htf a ha _ b hb _ ↦ by
      have hq : section_ F (codeSet V) t ∈ W := sep_mem_of_definable (by zfdef) hCW
      exact exists_correct h.subset h.aleph1 h.localizes h.ground hAB hδ ht htf hq ha hb
  have hTb {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In V) := restrict_mem_bounded hoW hTW h.aleph1 hTf hδ
  let K := ZFSet.sep (fun z ↦ ∃ δ ∈ aleph1In V, ∃ q ∈ powersetIn W (codeSet V),
    z = ZFSet.pair (restrict T δ) q ∧ ZFSet.pair (restrict T δ) q ∈ g) R
  have hK : K ∈ W := sep_mem_of_definable (by zfdef) hR
  refine ⟨K, hK, ZFSet.sep_subset, ?_, T, hTW, hTf, fun δ hδ ↦ ?_, fun f hf x hx E hE hEc ↦ ?_⟩
  · obtain ⟨i, hi, hif, hii⟩ := exists_selector_of_definable
      (P := fun z δ ↦ ∃ q ∈ powersetIn W (codeSet V),
        z = ZFSet.pair (restrict T δ) q ∧ ZFSet.pair (restrict T δ) q ∈ g) hK hoW (by zfdef)
      fun z hz ↦ (ZFSet.mem_sep.mp hz).2
    refine ⟨i, hi, hif, fun z hz z' hz' δ _ h h' ↦ ?_⟩
    obtain ⟨q, -, h1, h2⟩ := hii z hz
    obtain ⟨q', -, h3, h4⟩ := hii z' hz'
    rw [apply_eq_of_mem (isFunction_of_isFunc hif) h] at h1 h2
    rw [apply_eq_of_mem (isFunction_of_isFunc hif) h'] at h3 h4
    rw [h1, h3, (isFunction_of_isFunc hgf).2 _ _ _ h2 h4]
  · have hq := apply_mem_codomain hgf (hTb hδ)
    exact ⟨_, hq, ZFSet.mem_sep.mpr ⟨hgR _ (hTb hδ), δ, hδ, _, hq, rfl, hgi (hTb hδ)⟩⟩
  · have hf := ((mem_powersetIn hoW).mp hf).1
    have hx := ((mem_powersetIn hoW).mp hx).1
    obtain ⟨δ, hδE, hδ0, ζ, hζ, hrel⟩ :=
      hpred f hf x hx E ((mem_powersetIn hoW).mp hE).1 hEc
    have hδ := hEc.1 hδE
    have hδW := trans hoW hδ
    have hζo := (ZFSet.pair_mem_prod.mp (hTf.1 hζ)).2
    refine ⟨δ, hδE, hδ0, ζ, hζo, hζ, fun q hq hqK ↦ ⟨_, inter_mem hf hδW, _, inter_mem hx hδW,
      cutAt_inter, cutAt_inter, ?_⟩⟩
    obtain ⟨-, δ', -, q', -, he, hq'⟩ := ZFSet.mem_sep.mp hqK
    rw [← he] at hq'
    rw [hFg (hTb hδ), apply_eq_of_mem (isFunction_of_isFunc hgf) hq'] at hrel
    exact (tupleRel_iff hδW (restrict_mem hTW hδW) (trans hP hq) (inter_mem hf hδW)
      (inter_mem hx hδW) (trans hoW hζo)).mpr hrel

end Ground

/-- **The collapse of a predictive extension with `𝔠 = ℵ₂` satisfies the fan guessing
principle.** -/
theorem PredictiveExtension.fanGuessingIn_collapse {V : Set ZFSet.{u}} [TransitiveModel V]
    {W : CTM.{u}} (h : PredictiveExtension V W.carrier) (hc : ContinuumEqAleph2In W.carrier)
    {X : ZFSet.{u}} (hX : X ∈ W.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (collapseAleph2Poset W.carrier X hX) G) :
    FanGuessingIn (W.extend _ hG).carrier := by
  have hno := collapseAleph2_noNewAleph1Sequences W hX hG
  have hWN : W.carrier ⊆ (W.extend _ hG).carrier := hno.subset
  have hVN := h.subset.trans hWN
  have he := hno.aleph1In_eq.trans h.aleph1
  have hoW : aleph1In V ∈ W.carrier := h.subset aleph1In_mem
  have hCW := h.subset (codeSet_mem (V := V))
  have hP := powersetIn_mem hCW
  have hPo := powersetIn_mem hoW
  have hoo := prod_mem hoW hoW
  have hI := bounded_mem hoW
  obtain ⟨A, B, hAB⟩ := exists_guessTable h.ch
  have hAW := h.subset hAB.left_mem
  have hBW := h.subset hAB.right_mem
  intro Q hQ hQf
  rw [he] at hQf ⊢
  obtain ⟨F, hF, hFi⟩ := exists_answers (hWN hoW) (hWN hAW) (hWN hBW) hQ (hWN hCW)
  have hsec {t : ZFSet.{u}} (ht : t ∈ bounded W.carrier (aleph1In V)) :
      section_ F (codeSet V) t ∈ powersetIn W.carrier (codeSet V) := by
    have htN := hWN (trans hI ht)
    have hs : section_ F (codeSet V) t ∈ (W.extend _ hG).carrier :=
      sep_mem_of_definable (by zfdef) (hWN hCW)
    refine (mem_powersetIn hCW).mpr ⟨(hno.small_mem hs hCW ZFSet.sep_subset
      (hasInjectionIn_trans hs (hWN hCW) aleph1In_mem
        (hasInjectionIn_of_subset hs ZFSet.sep_subset) ?_)).1, ZFSet.sep_subset⟩
    obtain ⟨i, hi, hii⟩ := codeSet_small (V := V)
    rw [he]
    exact ⟨i, hVN hi, hii⟩
  -- The set of the pairs of a history and its task.
  let H := ZFSet.pairSep (fun t q ↦ ∀ y ∈ codeSet V, y ∈ q ↔ ZFSet.pair t y ∈ F)
    (bounded W.carrier (aleph1In V)) (powersetIn W.carrier (codeSet V))
  have hCN := hWN hCW
  have hH : H ∈ (W.extend _ hG).carrier := pairSep_mem (by zfdef) (hWN hI) (hWN hP)
  have hHZ : H ⊆ ZFSet.prod (bounded W.carrier (aleph1In V))
      (powersetIn W.carrier (codeSet V)) := fun z hz ↦ by
    obtain ⟨t, ht, q, hq, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ht, hq⟩
  have hrel := definable_tupleRel h.subset hAB
  have hHΦ : ∀ t ∈ bounded W.carrier (aleph1In V), ∃ z ∈ H,
      ∃ q ∈ powersetIn W.carrier (codeSet V), z = ZFSet.pair t q := fun t ht ↦
    ⟨_, ZFSet.mem_pairSep.mpr ⟨t, ht, _, hsec ht, rfl, fun y hy ↦
      ZFSet.mem_sep.trans (and_iff_right hy)⟩, _, hsec ht, rfl⟩
  have hrefl : ∀ R ∈ W.carrier, R ⊆ ZFSet.prod (bounded W.carrier (aleph1In V))
      (powersetIn W.carrier (codeSet V)) → (∀ t ∈ bounded W.carrier (aleph1In V), ∃ z ∈ R,
        ∃ q ∈ powersetIn W.carrier (codeSet V), z = ZFSet.pair t q) → ∃ K ∈ W.carrier, K ⊆ R ∧
          HasInjectionIn W.carrier K (aleph1In W.carrier) ∧
            ∃ T ∈ W.carrier, Works V W.carrier A B K T := fun R hR _ hRt ↦ by
    obtain ⟨K, hK, hKR, hKi, hT⟩ := h.exists_works hAB hR fun t ht ↦ by
      obtain ⟨x, hx, q, hq, rfl⟩ := hRt t ht
      exact ⟨q, hq, hx⟩
    exact ⟨K, hK, hKR, h.aleph1.symm ▸ hKi, hT⟩
  obtain ⟨K, hK, hKH, -, T, hTW, hTf, hTK, hT⟩ := collapseAleph2_reflection W hX hG hI
    (prod_mem hI hP) (h.aleph1 ▸ bounded_small hc.2)
    (Φ := fun t z ↦ ∃ q ∈ powersetIn W.carrier (codeSet V), z = ZFSet.pair t q)
    (Ψ := fun K ↦ ∃ T ∈ W.carrier, Works V W.carrier A B K T) (by zfdef) (by
      unfold Works CutAt PureDelta0.ClubAt
      zfdef [hrel]) hH hHZ hHΦ hrefl
  refine ⟨comp A T, comp_mem (hWN hAW) (hWN hTW), comp B T, comp_mem (hWN hBW) (hWN hTW),
    isGuess_comp hVN hAB hTf, fun f hf hfs x hx hxs g hg hgf ↦ ?_⟩
  have hdown {f : ZFSet.{u}} (hf : f ∈ (W.extend _ hG).carrier) (hfs : f ⊆ aleph1In V) :
      f ∈ powersetIn W.carrier (aleph1In V) := by
    have h' := (mem_powersetIn (M := (W.extend _ hG).carrier) aleph1In_mem).mpr
      ⟨hf, he.symm ▸ hfs⟩
    rwa [hno.powersetIn_aleph1In_eq, h.aleph1] at h'
  obtain ⟨E, hE, hEc, hEg⟩ := exists_club_closed (M := (W.extend _ hG).carrier)
    (R := fun ξ η ↦ ZFSet.pair ξ η ∈ g) (by zfdef) fun ξ hξ ↦ by
      rw [he] at hξ ⊢
      obtain ⟨η, hη, -⟩ := hgf.2 ξ hξ
      exact ⟨η, (ZFSet.pair_mem_prod.mp (hgf.1 hη)).2, hη⟩
  unfold IsClubIn at hEc
  rw [he] at hEc
  obtain ⟨δ, hδE, -, ζ, hζ, hδζ, hcor⟩ := hT f (hdown hf hfs) x (hdown hx hxs) E
    (hdown hE hEc.1) hEc
  have hδ := hEc.1 hδE
  have hδo := isOrdinal_aleph1In.isTransitive _ hδ
  have hδT := (isOrdinal_aleph1In.mem hδ).isTransitive
  obtain ⟨h0, hcl⟩ := hEg δ hδE
  refine ⟨δ, hδ, ⟨∅, h0, rfl⟩, fun ξ hξ η _ hη ↦ ?_,
    fun s' hs' v hv e hee B' hB' u hu c hc hrs hrv hhe hce hTr ↦ ?_⟩
  · obtain ⟨β, hβ, -, η', hη', h'⟩ := hcl ξ hξ
    rw [(hgf.2 ξ (hδo hξ)).unique hη h']
    exact hδT _ hβ hη'
  subst hhe hce
  obtain rfl := eq_comp_restrict hrs
  obtain rfl := eq_comp_restrict hrv
  have hδW := trans hoW hδ
  have htW : restrict T δ ∈ W.carrier := restrict_mem hTW hδW
  have hts : restrict T δ ⊆ ZFSet.prod (aleph1In V) (aleph1In V) := fun z hz ↦
    hTf.1 (mem_restrict.mp hz).1
  have hζW := trans hoW hζ
  obtain ⟨q, hq, hqK⟩ := hTK δ hδ
  obtain ⟨a, ha, b, hb, hfa, hxb, hg'⟩ := hcor q hq hqK
  obtain rfl := cut_eq hfa
  obtain rfl := cut_eq hxb
  have hg' := (tupleRel_iff hδW htW (trans hP hq) ha hb hζW).mp hg'
  obtain ⟨t', -, q', -, he', hq'⟩ := ZFSet.mem_pairSep.mp (hKH hqK)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  refine isCorrect_of_guessRel hVN hAB (hWN hTW) hTf hδ hδζ hee hB'
    (fun c hc c' hc' ↦ hQf δ hδ _ hu c hc c' hc') hTr (fun y ↦ ?_)
      (hg'.mono h.subset hWN hno.powersetIn_omega_eq hAB hδW htW hζW)
  rw [← hFi _ (hWN htW) hts, section_, ZFSet.mem_sep]
  exact ⟨fun hy ↦ ⟨((mem_powersetIn hCW).mp hq).2 hy,
    (hq' y (((mem_powersetIn hCW).mp hq).2 hy)).mp hy⟩, fun ⟨hy, h⟩ ↦ (hq' y hy).mpr h⟩

/-- **The last step over a predictive extension gives the fan guessing principle.** -/
theorem PredictiveExtension.fanGuessingIn_lastStep {V : Set ZFSet.{u}} [TransitiveModel V]
    {W N : CTM.{u}} (h : PredictiveExtension V W.carrier) (hc : ContinuumEqAleph2In W.carrier)
    (hN : LastStep W N) : FanGuessingIn N.carrier := by
  cases hN with
  | refl => exact h.fanGuessingIn
  | souslinTree hS hT hG => exact h.fanGuessingIn_souslinTree hS hT hG
  | collapse hG => exact h.fanGuessingIn_collapse hc _ hG

end TopologyByExample.Forcing.Capturing
