/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Bookkeeping
public import TopologyByExample.Forcing.RandomTreeIteration.Step
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.RandomTreeIteration.Runs
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Small cardinal numbers in models which keep catching

Let `K ⊆ N` be models with the same `ℵ₁`, and suppose that `K` satisfies the continuum hypothesis.
A Luzin set in `K` catches the cones, and its long constant runs catch the families of intervals.
If this remains true in `N`, then `non(ℳ) = ℵ₁`, respectively `𝔟 = 𝔰 = ℵ₁`, holds in `N`.

If each sequence of `ℵ₁` reals of `N` belongs to such a model `K`, then the sequence catches in `K`
its own rows outside some unbounded set. If this remains true in `N`, then `N` has no uncountable
`Q`-set.

* `KeepsSpined`: each catching relation of `K` with spines catches in `N`.
* `KeepsSpined.boundingNumber_and_splittingNumber`: this gives `𝔟 = 𝔰 = ℵ₁`.
* `meagreUniformityEqAleph1In_of_catches`: if the relations which catch the cones are kept, then
  `non(ℳ) = ℵ₁`.
* `Book.not_existsQSetIn_of_keepsSpined`: if all stages of a finite support iteration of length `ω₂`
  over a model of the continuum hypothesis are kept, then there is no uncountable `Q`-set.
* `Book.small_of_catches`: the three conclusions for such an iteration.
* `Book.cardinals_of_not_meagreCovering`: if in addition `cov(ℳ) > ℵ₁`, then `𝔠 = 2^ℵ₁ = ℵ₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A family with a spine in a set has a spine in each larger set. -/
theorem Spined.mono_values {N : Set ZFSet.{u}} {W I I' r E : ZFSet.{u}}
    (h : Spined N W I r E) (hI : I ⊆ I') : Spined N W I' r E := fun e he ↦ by
  obtain ⟨σ, hσ, hσf, h⟩ := h e he
  refine ⟨σ, hσ, ⟨fun z hz ↦ ?_, hσf.2⟩, h⟩
  obtain ⟨k, hk, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hσf.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hk, hI hi⟩

/-- A real belongs to a model which contains the set of its initial segments. -/
theorem isFunc_of_segments_mem {N K : Set ZFSet.{u}} [TransitiveModel N]
    [TransitiveModel K] {W x : ZFSet.{u}} (hW : W ∈ N) (hx : ZFSet.IsFunc W (cantorRealsIn K) x)
    (h : segments W x ∈ N) : ZFSet.IsFunc W (cantorRealsIn N) x := by
  refine ⟨fun z hz ↦ ?_, hx.2⟩
  obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hx.1 hz)
  have hxy := hz
  have hyf := (mem_cantorRealsIn.mp hy).2
  let S := ZFSet.sep (fun t ↦ ZFSet.pair ξ t ∈ segments W x) rndBinSeqs
  have hS : S ∈ N := sep_mem_of_definable (((PureDelta0.pair_mem 1 0 2).toDefinable1 (M := N)
    [ξ, segments W x] (by simp [trans hW hξ, h])).of_iff fun _ _ ↦ Iff.rfl) rndBinSeqs_mem
  have he : y = ZFSet.sUnion S := by
    ext z
    rw [ZFSet.mem_sUnion]
    constructor
    · intro hz
      obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hyf.1 hz)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
      have ht := restrict_mem_rndBinSeqs_of_cantor hyf (n + 1)
      exact ⟨_, ZFSet.mem_sep.mpr ⟨ht, mem_segments.mpr ⟨hξ, ht, y, hxy,
        fun _ h ↦ (mem_restrict.mp h).1⟩⟩, pair_mem_restrict.mpr ⟨hz, ZFSet.mem_insert _ _⟩⟩
    · rintro ⟨t, ht, hzt⟩
      obtain ⟨-, -, y', hy', hty⟩ := mem_segments.mp (ZFSet.mem_sep.mp ht).2
      obtain rfl := (isFunction_of_isFunc hx).2 _ _ _ hy' hxy
      exact hty hzt
  exact ZFSet.pair_mem_prod.mpr ⟨hξ, mem_cantorRealsIn.mpr ⟨he ▸ sUnion_mem hS, hyf⟩⟩

/-- A countable set which contains the finite binary sequences and the pairs of numbers. -/
@[expose] noncomputable def questions : ZFSet.{u} :=
  rndBinSeqs ∪ ZFSet.prod ZFSet.omega ZFSet.omega

theorem questions_mem {N : Set ZFSet.{u}} [TransitiveModel N] : questions.{u} ∈ N :=
  union_mem rndBinSeqs_mem (prod_mem omega_mem omega_mem)

theorem isCountableIn_questions {N : Set ZFSet.{u}} [TransitiveModel N] :
    IsCountableIn N questions.{u} :=
  isCountableIn_union rndBinSeqs_mem (prod_mem omega_mem omega_mem) isCountableIn_rndBinSeqs
    (hasInjectionIn_card_prod_self omega_mem (isCardinalIn_alephNatIn 0) fun _ h ↦ h)

variable {K N : Set ZFSet.{u}} [TransitiveModel K] [TransitiveModel N]

/-- Each relation of `K` between `ω₁` and `I` which catches a family with spines in `K` still
catches it in `N`. -/
@[expose] def KeepsSpined (K N : Set ZFSet.{u}) [TransitiveModel K] (I : ZFSet.{u}) : Prop :=
  ∀ r ∈ K, ∀ E ∈ K, (∀ e ∈ E, e ⊆ I) → Spined K (aleph1In K) I r E →
    Catches (aleph1In K) r E K → Catches (aleph1In K) r E N

omit [TransitiveModel N] in
theorem KeepsSpined.mono {I I' : ZFSet.{u}} (h : KeepsSpined K N I') (hI : I ⊆ I') :
    KeepsSpined K N I := fun r hr E hE hEI hs hc ↦
  h r hr E hE (fun e he ↦ (hEI e he).trans hI) (hs.mono_values hI) hc

/-- A sequence of reals of a smaller model with the same `ℵ₁`. -/
private theorem isFunc_mono (hKN : K ⊆ N) (h1 : aleph1In N = aleph1In K) {x : ZFSet.{u}}
    (hx : ZFSet.IsFunc (aleph1In K) (cantorRealsIn K) x) :
    ZFSet.IsFunc (aleph1In N) (cantorRealsIn N) x := by
  rw [h1]
  refine ⟨fun z hz ↦ ?_, hx.2⟩
  obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hx.1 hz)
  obtain ⟨hy, hyf⟩ := mem_cantorRealsIn.mp hy
  exact ZFSet.pair_mem_prod.mpr ⟨hξ, mem_cantorRealsIn.mpr ⟨hKN hy, hyf⟩⟩

/-- If a larger model with the same `ℵ₁` keeps the relations of a model of the continuum hypothesis
which catch the cones, then it satisfies `non(ℳ) = ℵ₁`. -/
theorem meagreUniformityEqAleph1In_of_catches (hCH : CHIn K) (hKN : K ⊆ N)
    (h1 : aleph1In N = aleph1In K)
    (h : ∀ r ∈ K, Catches (aleph1In K) r cones K → Catches (aleph1In K) r cones N) :
    MeagreUniformityEqAleph1In N := by
  obtain ⟨x, hx, hxf, hc⟩ := exists_catches_cones hCH
  exact Catches.meagreUniformityEqAleph1In (hKN hx) (isFunc_mono hKN h1 hxf)
    (h1.symm ▸ h _ (segments_mem aleph1In_mem hx) hc)

/-- If a larger model with the same `ℵ₁` keeps the catching relations of a model of the continuum
hypothesis, then it satisfies `𝔟 = 𝔰 = ℵ₁`. -/
theorem KeepsSpined.boundingNumber_and_splittingNumber
    (h : KeepsSpined K N (ZFSet.prod ZFSet.omega ZFSet.omega)) (hCH : CHIn K) (hKN : K ⊆ N)
    (h1 : aleph1In N = aleph1In K) :
    BoundingNumberEqAleph1In N ∧ SplittingNumberEqAleph1In N := by
  obtain ⟨x, hx, hxf, hc⟩ := exists_catches_cones hCH
  have hruns : HasRuns N x := hasRuns_of_catches (N₀ := K) fun k hk b hb ↦ by
    rw [h1]
    exact h _ (runs_mem aleph1In_mem hx (trans (trans omega_mem (zfNat_mem_omega 2)) hb)) _
      (starts_mem hk) (fun e he ↦ subset_of_mem_starts he) spined_runs (hc.runs hk hb)
  have hxf := isFunc_mono hKN h1 hxf
  exact ⟨hruns.boundingNumberEqAleph1In (hKN hx) hxf, hruns.splittingNumberEqAleph1In (hKN hx) hxf⟩

/-- Suppose that each sequence of `ℵ₁` reals belongs to a model of the continuum hypothesis with the
same `ℵ₁` whose catching relations are kept. Then there is no uncountable `Q`-set. -/
theorem not_existsQSetIn_of_keepsSpined
    (h : ∀ x ∈ N, ZFSet.IsFunc (aleph1In N) (cantorRealsIn N) x →
      ∃ (K : Set ZFSet.{u}) (_ : TransitiveModel K), CHIn K ∧ K ⊆ N ∧ aleph1In N = aleph1In K ∧
        segments (aleph1In N) x ∈ K ∧ KeepsSpined K N rndBinSeqs) : ¬ ExistsQSetIn N := by
  rintro ⟨X, hX, hXu, hXQ⟩
  obtain ⟨x, hx, hxi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hX hXu
  have hxf : ZFSet.IsFunc (aleph1In N) (cantorRealsIn N) x := by
    refine ⟨fun z hz ↦ ?_, hxi.1.2⟩
    obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hxi.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hXQ.1 hy⟩
  obtain ⟨K, hKt, hCH, hKN, h1, hr, h⟩ := h x hx hxf
  obtain ⟨A, hA, hAW, hAu, hc⟩ := exists_catches_rowsOff hCH rndBinSeqs_mem
    isCountableIn_rndBinSeqs hr
  rw [h1] at hr hxf hc
  refine Catches.not_isQSetIn hx hxi (hKN hA) (h1.symm ▸ hAW) (h1.symm ▸ hAu) (h1.symm ▸ ?_) hXQ
  exact h _ hr _ (rowsOff_mem aleph1In_mem rndBinSeqs_mem hr hA)
    (fun e he ↦ subset_of_mem_rowsOff he)
    (spined_rowsOff (isFunc_of_segments_mem aleph1In_mem hxf hr)) hc

namespace Book

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}

/-- If the final model of an iteration over a model of the continuum hypothesis keeps the catching
relations of all stages, then it has no uncountable `Q`-set. -/
theorem not_existsQSetIn_of_keepsSpined (hCH : CHIn M.carrier)
    (hG : IsGeneric (B.poset B.index_top) G)
    (h : ∀ γ, ∀ hγ : γ ∈ aleph2In M.carrier, ∀ hK : IsGeneric (B.poset (B.index_lt hγ)) (B.res G γ),
      KeepsSpined (M.extend _ hK).carrier (M.extend _ hG).carrier rndBinSeqs) :
    ¬ ExistsQSetIn (M.extend _ hG).carrier := by
  have hW := aleph1In_mem (M := M.carrier)
  have hI := rndBinSeqs_mem (M := M.carrier)
  have h1 := B.aleph1_stage B.index_top hG
  refine Forcing.not_existsQSetIn_of_keepsSpined fun x hx _ ↦ ?_
  have hr := segments_mem (N := (M.extend _ hG).carrier) aleph1In_mem hx
  obtain ⟨γ, hγ, hs⟩ := exists_stage_forall hG [segments (aleph1In (M.extend _ hG).carrier) x]
    fun Y hY ↦ by
      obtain rfl := List.mem_singleton.mp hY
      refine ⟨hr, _, prod_mem hW hI, hasInjectionIn_prod_of_bounds hW isCardinalIn_aleph1In
        omega_subset_aleph1In hW hI (hasInjectionIn_refl hW)
        (hasInjectionIn_trans hI omega_mem hW isCountableIn_rndBinSeqs
          (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)), ?_⟩
      rw [h1]
      exact segments_subset
  have hγs := isOrdinal_aleph2In.isTransitive _ hγ
  have hK := res_generic B.index_top (B.index_lt hγ) hγs hG
  exact ⟨_, (M.extend _ hK).model, B.chIn_stage hCH hγ hK,
    extend_mono B.index_top (B.index_lt hγ) hγs hG hK, h1.trans (B.aleph1_stage _ hK).symm,
    hs hK _ (List.mem_singleton.mpr rfl), h γ hγ hK⟩

/-- **Small cardinal numbers in the final model.** If the final model of an iteration over a model
of the continuum hypothesis keeps the catching relations of all stages, then `𝔟 = 𝔰 = ℵ₁`, and
there is no uncountable `Q`-set. -/
theorem small_of_catches (hCH : CHIn M.carrier) (hG : IsGeneric (B.poset B.index_top) G)
    (h : ∀ γ, ∀ hγ : γ ∈ aleph2In M.carrier, ∀ hK : IsGeneric (B.poset (B.index_lt hγ)) (B.res G γ),
      ∀ r ∈ (M.extend _ hK).carrier, ∀ E ∈ (M.extend _ hK).carrier, (∀ e ∈ E, e ⊆ questions) →
        Spined (M.extend _ hK).carrier (aleph1In M.carrier) questions r E →
        Catches (aleph1In M.carrier) r E (M.extend _ hK).carrier →
          Catches (aleph1In M.carrier) r E (M.extend _ hG).carrier) :
    BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
        ¬ ExistsQSetIn (M.extend _ hG).carrier := by
  have hkeeps {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier)
      (hK : IsGeneric (B.poset (B.index_lt hγ)) (B.res G γ)) :
      KeepsSpined (M.extend _ hK).carrier (M.extend _ hG).carrier questions := by
    unfold KeepsSpined
    rw [B.aleph1_stage (B.index_lt hγ) hK]
    exact h γ hγ hK
  have h0 : ∅ ∈ aleph2In M.carrier := omega_subset_alephNatIn 2 (zfNat_mem_omega 0)
  have h0s := isOrdinal_aleph2In.isTransitive _ h0
  have hK := res_generic B.index_top (B.index_lt h0) h0s hG
  obtain ⟨hb, hs⟩ := ((hkeeps h0 hK).mono fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
    |>.boundingNumber_and_splittingNumber (B.chIn_stage hCH h0 hK)
      (extend_mono B.index_top (B.index_lt h0) h0s hG hK)
      ((B.aleph1_stage B.index_top hG).trans (B.aleph1_stage _ hK).symm)
  exact ⟨hb, hs, not_existsQSetIn_of_keepsSpined hCH hG fun γ hγ hK ↦
    (hkeeps hγ hK).mono fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩

/-- If `cov(ℳ) > ℵ₁` in the final model of an iteration over a model of the generalised continuum
hypothesis, then `𝔠 = 2^ℵ₁ = ℵ₂` in this model. -/
theorem cardinals_of_not_meagreCovering (hGCH : GCHIn M.carrier)
    (hG : IsGeneric (B.poset B.index_top) G)
    (hcov : ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier) :
    ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier := by
  obtain ⟨h0, h1, -⟩ := ccc_aleph2_poset_cardinal_bounds M _
    (fsIter_hasCCC M B.mem B.func _ B.index_top) hasInjectionIn_fsDomain_aleph2 hGCH hG
  have hP := powersetIn_mem (omega_mem (M := (M.extend _ hG).carrier))
  have h2 := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hP aleph1In_mem
    (mt chIn_implies_meagreCoveringEqAleph1In hcov)
  exact ⟨⟨h2, h0⟩, hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem hP h1 h2⟩

end Book

end TopologyByExample.Forcing
