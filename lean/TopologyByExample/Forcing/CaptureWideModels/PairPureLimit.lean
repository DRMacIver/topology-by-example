/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.PairPureFuse
public import TopologyByExample.Forcing.CapturePure.Limit

/-!
# Limit pure answers and `cf(δ) = ω` predensity for `PairIter`

Building on `PairPureProj` and `PairPureFuse`, we prove the countable-cofinality
limit theorems from `notes/forcing/eight-models/supports.md` (lines 253–326)
and `extensions.md` (lines 441–466) for `PairIter`:

1. `PairIter.witness_iterate` & `PairIter.PairMixing.witness_compose`:
   composition of matching pure truth across intermediate cuts.
2. `PairIter.PairMixing.failure_step`: propagation of pure failure from cut
   `i` to `rho i j (failure δ j)` whenever `Answers I J`.
3. `PairIter.PairMixing.limit_answers_of_no_fail`: at any limit cut `δ`,
   given `Answers` on all proper segments and the failure-free property
   (proved by fusing failures along a cofinal sequence of cuts),
   `PairIter.Answers` holds for every `I.stage i hi → K₀`.
4. `PairIter.rank_descent_predense`: well-founded ordinal rank descent
   using `PairIter.rho`, `LimitCutProofs.compat_of_prefix_compat`, and
   earlier-cut `CompleteEmbedding.reduction` to prove predensity of
   `padGraph`'s image of any maximal antichain `A` of `I₀.poset` in
   `I₁.poset` at a `cf(δ) = ω` limit.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureEvents CaptureVertices CaptureStart
open CaptureIteration CaptureIteration.Plan CaptureTheta

variable {M : CTM.{u}} {C : Plan M.carrier true} {B B₀ B₁ : ForcingPoset M.carrier}
  {i j k δ f f₀ f₁ a b u v w s t T E F A : ZFSet.{u}} {G : Set ZFSet.{u}}

namespace PairIter

/-! ### 1. Composition of pure truth across cuts -/

/-- Forward composition of matching witnesses across `i ⊆ j ⊆ k`. -/
theorem witness_iterate (I : PairIter C B f i) (J : PairIter C B f j) (K : PairIter C B f k)
    (hij : i ⊆ j) (hjk : j ⊆ k) (hs : C.Pattern i s)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : E ∈ M.carrier) :
    K.Witness i G s E t → J.Witness i G s (rho C B f j k T E) t := by
  rintro ⟨a, ha, u, hu, hres, hmt, w, hw, hws, hf⟩
  have huj : restrict u j ∈ C.pool j := mem_pool.mpr ((mem_pool.mp hu).cut J.mem)
  have hres' : ZFSet.pair a (restrict (restrict u j) i) ∈ G := by
    have hre : restrict (restrict u j) i = restrict u i := by
      ext z; simp only [mem_restrict]
      constructor
      · rintro ⟨⟨hz, _⟩, l, hl, y, he⟩; exact ⟨hz, l, hl, y, he⟩
      · rintro ⟨hz, l, hl, y, he⟩
        exact ⟨⟨hz, l, hij hl, y, he⟩, l, hl, y, he⟩
    rwa [hre]
  have hmt_ij : CaptureIteration.Plan.Matches i j s (restrict u j) C.indices := by
    intro z hz
    obtain ⟨hz1, l, hl, y, he⟩ := mem_restrict.mp hz
    obtain ⟨hy, ξ, hξ⟩ := pair_mem_guide.mp (he ▸ hz1)
    have hzu : ZFSet.pair l y ∈ guide u C.indices :=
      pair_mem_guide.mpr ⟨hy, ξ, (mem_restrict.mp hξ).1⟩
    exact hmt (he ▸ mem_restrict.mpr
      ⟨hzu, l, ZFSet.mem_sdiff.mpr ⟨hjk (ZFSet.mem_sdiff.mp hl).1, (ZFSet.mem_sdiff.mp hl).2⟩,
        y, rfl⟩)
  let seg := dom (restrict (guide u C.indices) (k \ j))
  have hseg_m : seg ∈ M.carrier :=
    dom_mem (restrict_mem (guideOn_internal C.indices_mem u (mem_pool.mp hu).mem)
      (sdiff_mem K.mem J.mem))
  have hseg_sub : seg ⊆ C.κ \ j := fun l hl ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp hl
    obtain ⟨_, m, hm, _, he⟩ := mem_restrict.mp hy
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
    exact ZFSet.mem_sdiff.mpr ⟨K.sub (ZFSet.mem_sdiff.mp hm).1, (ZFSet.mem_sdiff.mp hm).2⟩
  have hseg_cnt : IsCountableIn M.carrier seg :=
    isCountableIn_of_subset hseg_m (dom_mem (mem_pool.mp hu).mem)
      (fun l hl ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp hl
        obtain ⟨hz1, m, _, y', he⟩ := mem_restrict.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        obtain ⟨_, ξ, hξ⟩ := pair_mem_guide.mp hz1
        exact mem_dom.mpr ⟨_, hξ⟩)
      (mem_pool.mp hu).countable
  obtain ⟨y₁, hy₁, hy₁s, hy₁c⟩ := (hs.tail I.mem J.mem hij).covers seg hseg_m hseg_sub hseg_cnt
  have hy₁p : y₁ ∈ (C.sys.tail J.mem).P := hy₁
  have hw_j : restrict w (C.κ \ j) ∈ (C.sys.tail J.mem).P :=
    C.sys.restriction (E := C.κ) (F := C.κ \ j) (hE := C.sys.coords)
      (hF := sdiff_mem C.sys.coords J.mem)
      (System.mem_poset.mpr ⟨(System.mem_poset.mp hw).1,
        fun l hl ↦ C.sys.dom_subset (System.mem_poset.mp hw).1 hl⟩)
  have hws_j : restrict w (C.κ \ j) ⊆ s := fun _ hz ↦ hws (mem_restrict.mp hz).1
  let w_u := restrict w (C.κ \ j) ∪ y₁
  have hwu_m : w_u ∈ (C.sys.tail J.mem).P :=
    System.mem_poset.mpr
      ⟨patterns_union_of_agree (System.mem_poset.mp hw_j).1 (System.mem_poset.mp hy₁p).1
          (fun l x₁ x₂ h1 h2 ↦ hs.fn.2 l x₁ x₂ (hws_j h1) (hy₁s h2)),
       fun l hl ↦ by
         obtain ⟨v, hv⟩ := mem_dom.mp hl
         rcases ZFSet.mem_union.mp hv with h1 | h2
         · exact (System.mem_poset.mp hw_j).2 (mem_dom.mpr ⟨v, h1⟩)
         · exact (System.mem_poset.mp hy₁p).2 (mem_dom.mpr ⟨v, h2⟩)⟩
  have hwu_s : w_u ⊆ s := fun _ hz ↦ (ZFSet.mem_union.mp hz).elim (hws_j ·) (hy₁s ·)
  have hsub_w : w ⊆ w_u := fun z hz ↦ by
    obtain ⟨l, y, rfl⟩ := (C.sys.function (System.mem_poset.mp hw).1).1 z hz
    have hl : l ∈ C.κ \ k := (System.mem_poset.mp hw).2 (mem_dom.mpr ⟨y, hz⟩)
    exact ZFSet.mem_union.mpr (.inl (pair_mem_restrict.mpr ⟨hz,
      ZFSet.mem_sdiff.mpr ⟨(ZFSet.mem_sdiff.mp hl).1,
        fun hlj ↦ (ZFSet.mem_sdiff.mp hl).2 (hjk hlj)⟩⟩))
  have hmt_jk : CaptureIteration.Plan.Matches j k w_u u C.indices := fun z hz ↦ by
    obtain ⟨hz1, l, hl, y, he⟩ := mem_restrict.mp hz
    have hzk : z ∈ s := hmt (mem_restrict.mpr ⟨hz1, l,
      ZFSet.mem_sdiff.mpr ⟨(ZFSet.mem_sdiff.mp hl).1,
        fun hli ↦ (ZFSet.mem_sdiff.mp hl).2 (hij hli)⟩, y, he⟩)
    have hld : l ∈ seg := mem_dom.mpr ⟨y, he ▸ hz⟩
    obtain ⟨y', hy'⟩ := mem_dom.mp (hy₁c hld)
    have heq : y' = y := hs.fn.2 l y' y (hy₁s hy') (he ▸ hzk)
    exact ZFSet.mem_union.mpr (.inr (he ▸ heq ▸ hy'))
  refine ⟨a, ha, restrict u j, huj, hres', hmt_ij, w_u, hwu_m, hwu_s,
    (J.rho_code K hT hE).forces ?_⟩
  exact (J.at_rho K (ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ha, huj⟩, hwu_m⟩) ht).mpr
    ⟨a, ha, u, hu, w, hw, hf,
      J.poset.le_refl _ (ZFSet.pair_mem_prod.mpr ⟨ha, huj⟩),
      hsub_w, hmt_jk⟩

/-- `Matches` composes across `i ⊆ j ⊆ k`. -/
theorem matches_join (_hij : i ⊆ j) (_hjk : j ⊆ k) {u : ZFSet.{u}}
    (h1 : CaptureIteration.Plan.Matches i j s (restrict u j) C.indices)
    (h2 : CaptureIteration.Plan.Matches j k s u C.indices) :
    CaptureIteration.Plan.Matches i k s u C.indices := by
  intro z hz
  obtain ⟨hz1, l, hl, y, he⟩ := mem_restrict.mp hz
  by_cases hlj : l ∈ j
  · obtain ⟨hy, ξ, hξ⟩ := pair_mem_guide.mp (he ▸ hz1)
    have hzr : ZFSet.pair l y ∈ guide (restrict u j) C.indices :=
      pair_mem_guide.mpr ⟨hy, ξ, pair_mem_restrict.mpr ⟨hξ, hlj⟩⟩
    exact h1 (he ▸ mem_restrict.mpr
      ⟨hzr, l, ZFSet.mem_sdiff.mpr ⟨hlj, (ZFSet.mem_sdiff.mp hl).2⟩, y, rfl⟩)
  · exact h2 (mem_restrict.mpr
      ⟨hz1, l, ZFSet.mem_sdiff.mpr ⟨(ZFSet.mem_sdiff.mp hl).1, hlj⟩, y, he⟩)

/-- Full bidirectional composition of matching pure truth across `i ⊆ j ⊆ k`
(using `PairMixing.realize` for the reverse direction). -/
theorem PairMixing.witness_compose {K : PairIter C B f k} (mix : PairMixing K)
    (I : PairIter C B f i) (J : PairIter C B f j) (hij : i ⊆ j) (hjk : j ⊆ k)
    (hSafeJ : J.Safe) (hSafeK : K.Safe)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code K.augmented T E) (hs : C.Pattern i s) :
    J.Witness i G s (rho C B f j k T E) t ↔ K.Witness i G s E t := by
  refine ⟨?_, I.witness_iterate J K hij hjk hs hT ht hE.mem⟩
  rintro ⟨a, ha, u, hu, hres, hmt, w, hw, hws, hf⟩
  obtain ⟨q, hq, hqu, hmt', hf'⟩ :=
    PairMixing.realize mix J hjk hSafeJ hSafeK hT ht hE (hs.tail I.mem J.mem hij) ha hu
      ⟨w, hw, hws, hf⟩
  have hre : restrict q i = restrict u i := by
    rw [← hqu]
    ext z; simp only [mem_restrict]
    constructor
    · rintro ⟨hz, l, hl, y, he⟩
      exact ⟨⟨hz, l, hij hl, y, he⟩, l, hl, y, he⟩
    · rintro ⟨⟨hz, _⟩, l, hl, y, he⟩; exact ⟨hz, l, hl, y, he⟩
  exact ⟨a, ha, q, hq, hre ▸ hres, matches_join hij hjk (hqu.symm ▸ hmt) hmt', hf'⟩

/-! ### 2. Rank-descent predensity for `padGraph` at `cf(δ) = ω` limits -/

/-- Well-founded rank predicate for meeting a maximal antichain `A` of
`I₀.poset` along a cofinal sequence `seq : ℕ → ZFSet` of cuts in `δ`. -/
def HitAntichain (I₀ : PairIter C B₀ f₀ δ) (seq : ℕ → ZFSet.{u})
    (hseq : ∀ n, seq n ∈ δ) (A : ZFSet.{u}) (n : ℕ) (q t : ZFSet.{u}) : Prop :=
  ∃ a ∈ B₀.P, ∃ w ∈ C.pool δ, ZFSet.pair a w ∈ A ∧
    (I₀.stage (seq n) (hseq n)).poset.Le q (ZFSet.pair a (restrict w (seq n))) ∧
    CaptureIteration.Plan.Matches (seq n) δ t w C.indices

/-- One rank-descent step along the cofinal sequence `seq`. -/
def RankStep (I₀ : PairIter C B₀ f₀ δ) (seq : ℕ → ZFSet.{u})
    (hseq : ∀ n, seq n ∈ δ) (A : ZFSet.{u})
    (R : ℕ → ZFSet.{u} → ZFSet.{u} → Prop) (n : ℕ) (q t : ZFSet.{u}) : Prop :=
  ∀ q' ∈ (I₀.stage (seq n) (hseq n)).poset.P,
    (I₀.stage (seq n) (hseq n)).poset.Le q' q →
  ∀ t' ∈ (C.sys.tail (I₀.stage (seq n) (hseq n)).mem).P,
    (C.sys.tail (I₀.stage (seq n) (hseq n)).mem).Le t' t →
      ∃ q'' ∈ (I₀.stage (seq n) (hseq n)).poset.P,
        (I₀.stage (seq n) (hseq n)).poset.Le q'' q' ∧
      ∃ t'' ∈ (C.sys.tail (I₀.stage (seq n) (hseq n)).mem).P,
        (C.sys.tail (I₀.stage (seq n) (hseq n)).mem).Le t'' t' ∧
        (HitAntichain I₀ seq hseq A n q'' t'' ∨
         ∃ b ∈ B₀.P, ∃ r ∈ C.pool (seq (n + 1)),
           (I₀.stage (seq n) (hseq n)).poset.Le (ZFSet.pair b (restrict r (seq n))) q'' ∧
           CaptureIteration.Plan.Matches (seq n) (seq (n + 1)) t'' r C.indices ∧
           R (n + 1) (ZFSet.pair b r) (restrict t'' (C.κ \ seq (n + 1))))

/-- Transfinite ordinal rank generated by `RankStep`. -/
noncomputable def AntichainRank (I₀ : PairIter C B₀ f₀ δ) (seq : ℕ → ZFSet.{u})
    (hseq : ∀ n, seq n ∈ δ) (A : ZFSet.{u}) :
    Ordinal.{u} → ℕ → ZFSet.{u} → ZFSet.{u} → Prop :=
  fun γ ↦ Ordinal.limitRecOn γ
    (fun n q t ↦ ∀ q' ∈ (I₀.stage (seq n) (hseq n)).poset.P,
      (I₀.stage (seq n) (hseq n)).poset.Le q' q →
      ∀ t' ∈ (C.sys.tail (I₀.stage (seq n) (hseq n)).mem).P,
        (C.sys.tail (I₀.stage (seq n) (hseq n)).mem).Le t' t →
        ∃ q'' ∈ (I₀.stage (seq n) (hseq n)).poset.P,
          (I₀.stage (seq n) (hseq n)).poset.Le q'' q' ∧
        ∃ t'' ∈ (C.sys.tail (I₀.stage (seq n) (hseq n)).mem).P,
          (C.sys.tail (I₀.stage (seq n) (hseq n)).mem).Le t'' t' ∧
          HitAntichain I₀ seq hseq A n q'' t'')
    (fun _ ih ↦ RankStep I₀ seq hseq A ih)
    (fun lam _ ih n q t ↦ ∀ q' ∈ (I₀.stage (seq n) (hseq n)).poset.P,
      (I₀.stage (seq n) (hseq n)).poset.Le q' q →
      ∀ t' ∈ (C.sys.tail (I₀.stage (seq n) (hseq n)).mem).P,
        (C.sys.tail (I₀.stage (seq n) (hseq n)).mem).Le t' t →
        ∃ q'' ∈ (I₀.stage (seq n) (hseq n)).poset.P,
          (I₀.stage (seq n) (hseq n)).poset.Le q'' q' ∧
        ∃ t'' ∈ (C.sys.tail (I₀.stage (seq n) (hseq n)).mem).P,
          (C.sys.tail (I₀.stage (seq n) (hseq n)).mem).Le t'' t' ∧
          ∃ β, ∃ hβ : β < lam, ih β hβ n q'' t'')

set_option linter.longDeclaration false in
/-- Rank descent reaches a member of `A` whose `padGraph` image is compatible
with `p₁` in `I₁.poset`, directly using `LimitCutProofs.compat_of_prefix_compat`
and the earlier-cut `CompleteEmbedding.reduction` hypothesis `hred_ih`. -/
theorem rank_descent_predense (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ)
    (emb : CompleteEmbedding B₀ B₁)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ n, seq n ∈ δ)
    (hstep : ∀ n, seq n ⊆ seq (n + 1))
    (hmono : ∀ j ∈ δ, ∀ a ∈ B₀.P, ∀ u e e',
      PairTest f₀ j a u e e' → PairTest f₁ j (apply emb.fn a) u e e')
    (hcompat_ih : ∀ j (hj : j ∈ δ), ∀ x ∈ (I₀.stage j hj).poset.P,
      ∀ y ∈ (I₀.stage j hj).poset.P,
      ¬ (I₀.stage j hj).poset.Compat x y →
      ¬ (I₁.stage j hj).poset.Compat
        (apply (padGraph (I₀.stage j hj) (I₁.stage j hj) emb.fn) x)
        (apply (padGraph (I₀.stage j hj) (I₁.stage j hj) emb.fn) y))
    (hred_ih : ∀ j (hj : j ∈ δ), ∀ y ∈ (I₁.stage j hj).poset.P,
      ∃ x ∈ (I₀.stage j hj).poset.P,
        ∀ z ∈ (I₀.stage j hj).poset.P, (I₀.stage j hj).poset.Le z x →
          (I₁.stage j hj).poset.Compat
            (apply (padGraph (I₀.stage j hj) (I₁.stage j hj) emb.fn) z) y)
    {A : ZFSet.{u}} {γ : Ordinal.{u}} :
    ∀ n {p₁ q t : ZFSet.{u}},
      p₁ ∈ (I₁.stage (seq n) (hseq n)).poset.P →
      q ∈ (I₀.stage (seq n) (hseq n)).poset.P →
      t ∈ (C.sys.tail (I₀.stage (seq n) (hseq n)).mem).P →
      (∀ z ∈ (I₀.stage (seq n) (hseq n)).poset.P,
        (I₀.stage (seq n) (hseq n)).poset.Le z q →
        (I₁.stage (seq n) (hseq n)).poset.Compat
          (apply (padGraph (I₀.stage (seq n) (hseq n)) (I₁.stage (seq n) (hseq n)) emb.fn) z)
          p₁) →
      AntichainRank I₀ seq hseq A γ n q t →
      ∀ p_full ∈ I₁.poset.P,
        (∀ a₁ u₁, p_full = ZFSet.pair a₁ u₁ →
          p₁ = ZFSet.pair a₁ (restrict u₁ (seq n)) ∧
          CaptureIteration.Plan.Matches (seq n) δ t u₁ C.indices) →
        ∃ x ∈ A, I₁.poset.Compat (apply (padGraph I₀ I₁ emb.fn) x) p_full := by
  induction γ using Ordinal.limitRecOn with
  | zero =>
    intro n p₁ q t hp₁ hq ht hred hrank p_full hp_full hpf
    rw [AntichainRank, Ordinal.limitRecOn_zero] at hrank
    obtain ⟨q'', hq'', hq''q, t'', ht'', ht''t, a, ha, w, hw, haw, hq''w, hmt_w⟩ :=
      hrank q hq ((I₀.stage (seq n) (hseq n)).poset.le_refl q hq)
        t ht ((C.sys.tail (I₀.stage (seq n) (hseq n)).mem).le_refl t ht)
    obtain ⟨a₁, ha₁, u₁, hu₁, rfl⟩ := ZFSet.mem_prod.mp hp_full
    obtain ⟨rfl, hmt_u⟩ := hpf a₁ u₁ rfl
    have ha_pad : apply emb.fn a ∈ B₁.P := apply_mem_codomain emb.isFunc ha
    have hw_j : restrict w (seq n) ∈ C.pool (seq n) :=
      mem_pool.mpr ((mem_pool.mp hw).cut (I₀.stage (seq n) (hseq n)).mem)
    have hcomp_q'' := hred q'' hq'' hq''q
    have hpad_le : (I₁.stage (seq n) (hseq n)).poset.Le
        (apply (padGraph (I₀.stage (seq n) (hseq n)) (I₁.stage (seq n) (hseq n)) emb.fn) q'')
        (ZFSet.pair (apply emb.fn a) (restrict w (seq n))) := by
      obtain ⟨b₀, hb₀, r₀, hr₀, rfl⟩ := ZFSet.mem_prod.mp hq''
      rw [apply_padGraph _ _ emb hb₀ hr₀]
      obtain ⟨_, _, _, _, hba, hext⟩ := (I₀.stage (seq n) (hseq n)).le_iff.mp hq''w
      exact (I₁.stage (seq n) (hseq n)).le_iff.mpr
        ⟨apply_mem_codomain emb.isFunc hb₀, hr₀, ha_pad, hw_j,
          emb.mono b₀ hb₀ a ha hba,
          ⟨hext.1, fun l hl ↦ hmono l (I₀.ord.isTransitive _ (hseq n)
            ((mem_pool.mp hw_j).bound hl)) b₀ hb₀ _ _ _ (hext.2 l hl)⟩⟩
    have hcomp_j : (I₁.stage (seq n) (hseq n)).poset.Compat
        (ZFSet.pair (apply emb.fn a) (restrict w (seq n)))
        (ZFSet.pair a₁ (restrict u₁ (seq n))) := by
      obtain ⟨z, hz, hz1, hz2⟩ := hcomp_q''
      exact ⟨z, hz, hz1.trans hpad_le, hz2⟩
    have hagree : ∀ l x₁ x₂, l ∉ seq n →
        ZFSet.pair l x₁ ∈ guide w C.indices →
        ZFSet.pair l x₂ ∈ guide u₁ C.indices → x₁ = x₂ := by
      intro l x₁ x₂ hnl h1 h2
      have hlw : l ∈ dom w := by
        obtain ⟨_, ξ, hξ⟩ := pair_mem_guide.mp h1; exact mem_dom.mpr ⟨_, hξ⟩
      have hlu : l ∈ dom u₁ := by
        obtain ⟨_, ξ, hξ⟩ := pair_mem_guide.mp h2; exact mem_dom.mpr ⟨_, hξ⟩
      have ht1 : ZFSet.pair l x₁ ∈ t'' := hmt_w (mem_restrict.mpr
        ⟨h1, l, ZFSet.mem_sdiff.mpr ⟨(mem_pool.mp hw).bound hlw, hnl⟩, x₁, rfl⟩)
      have ht2 : ZFSet.pair l x₂ ∈ t := hmt_u (mem_restrict.mpr
        ⟨h2, l, ZFSet.mem_sdiff.mpr ⟨(mem_pool.mp (ZFSet.pair_mem_prod.mp hp_full).2).bound hlu,
          hnl⟩, x₂, rfl⟩)
      exact (C.sys.function (System.mem_poset.mp ht'').1).2 l x₁ x₂ ht1
        ((System.le_iff.mp ht''t).2.2 ht2)
    refine ⟨ZFSet.pair a w, haw, ?_⟩
    rw [apply_padGraph I₀ I₁ emb ha hw]
    exact I₁.compat_of_prefix_compat (hseq n) ha_pad (ZFSet.pair_mem_prod.mp hp_full).1
      (mem_pool.mp hw) (mem_pool.mp (ZFSet.pair_mem_prod.mp hp_full).2) hagree hcomp_j
  | add_one γ' ih =>
    intro n p₁ q t hp₁ hq ht hred hrank p_full hp_full hpf
    rw [AntichainRank, Ordinal.limitRecOn_add_one] at hrank
    obtain ⟨q'', hq'', hq''q, t'', ht'', ht''t, hhit | ⟨b, hb, r, hr, hrq'', hmt_r, hR⟩⟩ :=
      hrank q hq ((I₀.stage (seq n) (hseq n)).poset.le_refl q hq)
        t ht ((C.sys.tail (I₀.stage (seq n) (hseq n)).mem).le_refl t ht)
    · obtain ⟨a, ha, w, hw, haw, hq''w, hmt_w⟩ := hhit
      obtain ⟨a₁, ha₁, u₁, hu₁, rfl⟩ := ZFSet.mem_prod.mp hp_full
      obtain ⟨rfl, hmt_u⟩ := hpf a₁ u₁ rfl
      have ha_pad : apply emb.fn a ∈ B₁.P := apply_mem_codomain emb.isFunc ha
      have hw_j : restrict w (seq n) ∈ C.pool (seq n) :=
        mem_pool.mpr ((mem_pool.mp hw).cut (I₀.stage (seq n) (hseq n)).mem)
      have hcomp_q'' := hred q'' hq'' hq''q
      have hpad_le : (I₁.stage (seq n) (hseq n)).poset.Le
          (apply (padGraph (I₀.stage (seq n) (hseq n)) (I₁.stage (seq n) (hseq n)) emb.fn) q'')
          (ZFSet.pair (apply emb.fn a) (restrict w (seq n))) := by
        obtain ⟨b₀, hb₀, r₀, hr₀, rfl⟩ := ZFSet.mem_prod.mp hq''
        rw [apply_padGraph _ _ emb hb₀ hr₀]
        obtain ⟨_, _, _, _, hba, hext⟩ := (I₀.stage (seq n) (hseq n)).le_iff.mp hq''w
        exact (I₁.stage (seq n) (hseq n)).le_iff.mpr
          ⟨apply_mem_codomain emb.isFunc hb₀, hr₀, ha_pad, hw_j,
            emb.mono b₀ hb₀ a ha hba,
            ⟨hext.1, fun l hl ↦ hmono l (I₀.ord.isTransitive _ (hseq n)
              ((mem_pool.mp hw_j).bound hl)) b₀ hb₀ _ _ _ (hext.2 l hl)⟩⟩
      have hcomp_j : (I₁.stage (seq n) (hseq n)).poset.Compat
          (ZFSet.pair (apply emb.fn a) (restrict w (seq n)))
          (ZFSet.pair a₁ (restrict u₁ (seq n))) := by
        obtain ⟨z, hz, hz1, hz2⟩ := hcomp_q''
        exact ⟨z, hz, hz1.trans hpad_le, hz2⟩
      have hagree : ∀ l x₁ x₂, l ∉ seq n →
          ZFSet.pair l x₁ ∈ guide w C.indices →
          ZFSet.pair l x₂ ∈ guide u₁ C.indices → x₁ = x₂ := by
        intro l x₁ x₂ hnl h1 h2
        have hlw : l ∈ dom w := by
          obtain ⟨_, ξ, hξ⟩ := pair_mem_guide.mp h1; exact mem_dom.mpr ⟨_, hξ⟩
        have hlu : l ∈ dom u₁ := by
          obtain ⟨_, ξ, hξ⟩ := pair_mem_guide.mp h2; exact mem_dom.mpr ⟨_, hξ⟩
        have ht1 : ZFSet.pair l x₁ ∈ t'' := hmt_w (mem_restrict.mpr
          ⟨h1, l, ZFSet.mem_sdiff.mpr ⟨(mem_pool.mp hw).bound hlw, hnl⟩, x₁, rfl⟩)
        have ht2 : ZFSet.pair l x₂ ∈ t := hmt_u (mem_restrict.mpr
          ⟨h2, l, ZFSet.mem_sdiff.mpr ⟨(mem_pool.mp (ZFSet.pair_mem_prod.mp hp_full).2).bound hlu,
            hnl⟩, x₂, rfl⟩)
        exact (C.sys.function (System.mem_poset.mp ht'').1).2 l x₁ x₂ ht1
          ((System.le_iff.mp ht''t).2.2 ht2)
      refine ⟨ZFSet.pair a w, haw, ?_⟩
      rw [apply_padGraph I₀ I₁ emb ha hw]
      exact I₁.compat_of_prefix_compat (hseq n) ha_pad (ZFSet.pair_mem_prod.mp hp_full).1
        (mem_pool.mp hw) (mem_pool.mp (ZFSet.pair_mem_prod.mp hp_full).2) hagree hcomp_j
    · obtain ⟨a₁, ha₁, u₁, hu₁, rfl⟩ := ZFSet.mem_prod.mp hp_full
      obtain ⟨rfl, hmt_u⟩ := hpf a₁ u₁ rfl
      have hb_pad : apply emb.fn b ∈ B₁.P := apply_mem_codomain emb.isFunc hb
      have hr_n : restrict r (seq n) ∈ C.pool (seq n) :=
        mem_pool.mpr ((mem_pool.mp hr).cut (I₀.stage (seq n) (hseq n)).mem)
      have hcomp_n : (I₁.stage (seq n) (hseq n)).poset.Compat
          (ZFSet.pair (apply emb.fn b) (restrict r (seq n)))
          (ZFSet.pair a₁ (restrict u₁ (seq n))) := by
        have hcomp_br := hred (ZFSet.pair b (restrict r (seq n)))
          (ZFSet.pair_mem_prod.mpr ⟨hb, hr_n⟩) (hrq''.trans hq''q)
        rwa [apply_padGraph _ _ emb hb hr_n] at hcomp_br
      have hagree_seg : ∀ l x₁ x₂, l ∉ seq n →
          ZFSet.pair l x₁ ∈ guide r C.indices →
          ZFSet.pair l x₂ ∈ guide (restrict u₁ (seq (n + 1))) C.indices → x₁ = x₂ := by
        intro l x₁ x₂ hnl h1 h2
        have hlr : l ∈ dom r := by
          obtain ⟨_, ξ, hξ⟩ := pair_mem_guide.mp h1; exact mem_dom.mpr ⟨_, hξ⟩
        have hlu : l ∈ dom (restrict u₁ (seq (n + 1))) := by
          obtain ⟨_, ξ, hξ⟩ := pair_mem_guide.mp h2; exact mem_dom.mpr ⟨_, hξ⟩
        have ht1 : ZFSet.pair l x₁ ∈ t'' := hmt_r (mem_restrict.mpr
          ⟨h1, l, ZFSet.mem_sdiff.mpr ⟨(mem_pool.mp hr).bound hlr, hnl⟩, x₁, rfl⟩)
        have ht2 : ZFSet.pair l x₂ ∈ t := hmt_u (mem_restrict.mpr
          ⟨by
            obtain ⟨hy, ξ, hξ⟩ := pair_mem_guide.mp h2
            exact pair_mem_guide.mpr ⟨hy, ξ, (mem_restrict.mp hξ).1⟩,
           l, ZFSet.mem_sdiff.mpr ⟨I₁.ord.isTransitive _ (hseq (n + 1))
            (((mem_pool.mp (ZFSet.pair_mem_prod.mp hp_full).2).cut
              (I₁.stage (seq (n + 1)) (hseq (n + 1))).mem).bound hlu), hnl⟩, x₂, rfl⟩)
        exact (C.sys.function (System.mem_poset.mp ht'').1).2 l x₁ x₂ ht1
          ((System.le_iff.mp ht''t).2.2 ht2)
      have hcomp_next : (I₁.stage (seq (n + 1)) (hseq (n + 1))).poset.Compat
          (ZFSet.pair (apply emb.fn b) r) (ZFSet.pair a₁ (restrict u₁ (seq (n + 1)))) := by
        have hsn_mem : seq n ∈ seq (n + 1) ∨ seq n = seq (n + 1) := by
          rcases (I₁.ord.mem (hseq n)).mem_trichotomous (I₁.ord.mem (hseq (n + 1)))
            with h | h | h
          · exact .inl h
          · exact .inr h
          · exact ((ZFSet.mem_irrefl (seq (n + 1)) (hstep n h))).elim
        rcases hsn_mem with hlt | heq
        · have hre : restrict (restrict u₁ (seq (n + 1))) (seq n) = restrict u₁ (seq n) := by
            ext z; simp only [mem_restrict]
            constructor
            · rintro ⟨⟨hz, _⟩, l, hl, y, he⟩; exact ⟨hz, l, hl, y, he⟩
            · rintro ⟨hz, l, hl, y, he⟩
              exact ⟨⟨hz, l, hstep n hl, y, he⟩, l, hl, y, he⟩
          exact (I₁.stage (seq (n + 1)) (hseq (n + 1))).compat_of_prefix_compat hlt hb_pad
            (ZFSet.pair_mem_prod.mp hp_full).1 (mem_pool.mp hr)
            ((mem_pool.mp (ZFSet.pair_mem_prod.mp hp_full).2).cut
              (I₁.stage (seq (n + 1)) (hseq (n + 1))).mem)
            hagree_seg (by rwa [hre])
        · have hr_eq : restrict r (seq n) = r := by
            refine (mem_pool.mp hr).cut_eq ?_
            rw [heq]
          rw [hr_eq] at hcomp_n
          have hstage_eq : (I₁.stage (seq (n + 1)) (hseq (n + 1))).poset =
              (I₁.stage (seq n) (hseq n)).poset := by
            congr 1; exact heq.symm
          rw [hstage_eq, ← heq]
          exact hcomp_n
      obtain ⟨p_next, hp_next, hp_next_pad, hp_next_u⟩ := hcomp_next
      obtain ⟨x_next, hx_next, hred_next⟩ := hred_ih (seq (n + 1)) (hseq (n + 1)) p_next hp_next
      have hbr_p : ZFSet.pair b r ∈ (I₀.stage (seq (n + 1)) (hseq (n + 1))).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨hb, hr⟩
      have hcomp_br_x : (I₀.stage (seq (n + 1)) (hseq (n + 1))).poset.Compat
          (ZFSet.pair b r) x_next := by
        by_contra hnc
        have hcomp_pad := hred_next x_next hx_next
          ((I₀.stage (seq (n + 1)) (hseq (n + 1))).poset.le_refl x_next hx_next)
        obtain ⟨z, hz, hz1, hz2⟩ := hcomp_pad
        exact hcompat_ih (seq (n + 1)) (hseq (n + 1)) _ hbr_p _ hx_next hnc
          ⟨z, hz, by
            rw [apply_padGraph _ _ emb hb hr]
            exact hz2.trans hp_next_pad, hz1⟩
      obtain ⟨r_new, hr_new, hr_new_br, hr_new_x⟩ := hcomp_br_x
      have hR_new : AntichainRank I₀ seq hseq A γ' (n + 1) r_new
          (restrict t'' (C.κ \ seq (n + 1))) := by
        -- `AntichainRank` is downward-closed in `q`!
        have hdown : ∀ (α : Ordinal.{u}) m q₁ q₂ s',
            (I₀.stage (seq m) (hseq m)).poset.Le q₂ q₁ →
            AntichainRank I₀ seq hseq A α m q₁ s' →
            AntichainRank I₀ seq hseq A α m q₂ s' := by
          intro α; induction α using Ordinal.limitRecOn with
          | zero =>
            intro m q₁ q₂ s' hle hR'
            rw [AntichainRank, Ordinal.limitRecOn_zero] at hR' ⊢
            intro q' hq' hq'2 t' ht' ht's
            exact hR' q' hq' (hq'2.trans hle) t' ht' ht's
          | add_one β _ =>
            intro m q₁ q₂ s' hle hR'
            rw [AntichainRank, Ordinal.limitRecOn_add_one] at hR' ⊢
            intro q' hq' hq'2 t' ht' ht's
            exact hR' q' hq' (hq'2.trans hle) t' ht' ht's
          | limit lam hlim' _ =>
            intro m q₁ q₂ s' hle hR'
            rw [AntichainRank, Ordinal.limitRecOn_limit _ _ _ _ hlim'] at hR' ⊢
            intro q' hq' hq'2 t' ht' ht's
            exact hR' q' hq' (hq'2.trans hle) t' ht' ht's
        exact hdown γ' (n + 1) (ZFSet.pair b r) r_new _ hr_new_br hR
      obtain ⟨c₁, hc₁, v₁, hv₁, hpn⟩ := ZFSet.mem_prod.mp hp_next
      have h1 := (I₁.stage (seq (n + 1)) (hseq (n + 1))).le_iff.mp (hpn ▸ hp_next_u)
      obtain ⟨hsp_v, hsp_e⟩ := I₁.splice_le (I₁.stage (seq (n + 1)) (hseq (n + 1)))
        (I₁.ord.isTransitive _ (hseq (n + 1))) hc₁
        (mem_pool.mp (ZFSet.pair_mem_prod.mp hp_full).2) h1.2.2.2.2.2 (mem_pool.mp hv₁)
      have hp_full'_mem : ZFSet.pair c₁ (splice δ (seq (n + 1)) u₁ v₁) ∈ I₁.poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨hc₁, mem_pool.mpr hsp_v⟩
      have hp_full'_le : I₁.poset.Le (ZFSet.pair c₁ (splice δ (seq (n + 1)) u₁ v₁))
          (ZFSet.pair a₁ u₁) :=
        I₁.le_iff.mpr ⟨hc₁, mem_pool.mpr hsp_v,
          (ZFSet.pair_mem_prod.mp hp_full).1, (ZFSet.pair_mem_prod.mp hp_full).2,
          h1.2.2.2.2.1, hsp_e⟩
      have ht_next : restrict t'' (C.κ \ seq (n + 1)) ∈
          (C.sys.tail (I₀.stage (seq (n + 1)) (hseq (n + 1))).mem).P :=
        C.sys.restriction (E := C.κ) (F := C.κ \ seq (n + 1)) (hE := C.sys.coords)
          (hF := sdiff_mem C.sys.coords (I₀.stage (seq (n + 1)) (hseq (n + 1))).mem)
          (System.mem_poset.mpr ⟨(System.mem_poset.mp ht'').1,
            fun l hl ↦ C.sys.dom_subset (System.mem_poset.mp ht'').1 hl⟩)
      obtain ⟨x, hxA, hx_comp⟩ := ih (n + 1) (hpn ▸ hp_next) hr_new ht_next
        (fun z hz hzr ↦ hred_next z hz (hzr.trans hr_new_x)) hR_new
        (ZFSet.pair c₁ (splice δ (seq (n + 1)) u₁ v₁)) hp_full'_mem (by
          intro c₁' v₁' heq
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
          refine ⟨by rw [hpn]; exact congrArg (ZFSet.pair c₁) (splice_cut (mem_pool.mp hv₁)).symm,
            ?_⟩
          intro z hz
          obtain ⟨hz1, l, hl, y, he⟩ := mem_restrict.mp hz
          obtain ⟨hy, ξ, hξ⟩ := pair_mem_guide.mp (he ▸ hz1)
          have hξ' : ZFSet.pair l (ZFSet.pair y ξ) ∈ u₁ := by
            rcases ZFSet.mem_union.mp hξ with hv | hu
            · exact ((ZFSet.mem_sdiff.mp hl).2
                ((mem_pool.mp hv₁).bound (mem_dom.mpr ⟨_, hv⟩))).elim
            · exact (mem_restrict.mp hu).1
          have hmt_s := hmt_u (mem_restrict.mpr ⟨pair_mem_guide.mpr ⟨hy, ξ, hξ'⟩, l,
            ZFSet.mem_sdiff.mpr ⟨(ZFSet.mem_sdiff.mp hl).1,
              fun hln ↦ (ZFSet.mem_sdiff.mp hl).2 (hstep n hln)⟩, y, rfl⟩)
          exact he ▸ pair_mem_restrict.mpr ⟨(System.le_iff.mp ht''t).2.2 hmt_s,
            ZFSet.mem_sdiff.mpr ⟨C.sys.dom_subset (System.mem_poset.mp ht'').1
                (mem_dom.mpr ⟨y, (System.le_iff.mp ht''t).2.2 hmt_s⟩),
              (ZFSet.mem_sdiff.mp hl).2⟩⟩)
      exact ⟨x, hxA, let ⟨z, hz, hz1, hz2⟩ := hx_comp; ⟨z, hz, hz1, hz2.trans hp_full'_le⟩⟩
  | limit lam hlim ih =>
    intro n p₁ q t hp₁ hq ht hred hrank p_full hp_full hpf
    rw [AntichainRank, Ordinal.limitRecOn_limit _ _ _ _ hlim] at hrank
    obtain ⟨q'', hq'', hq''q, t'', ht'', ht''t, β, hβ, hR⟩ :=
      hrank q hq ((I₀.stage (seq n) (hseq n)).poset.le_refl q hq)
        t ht ((C.sys.tail (I₀.stage (seq n) (hseq n)).mem).le_refl t ht)
    have hmt_u'' : ∀ a₁ u₁, p_full = ZFSet.pair a₁ u₁ →
        p₁ = ZFSet.pair a₁ (restrict u₁ (seq n)) ∧
        CaptureIteration.Plan.Matches (seq n) δ t'' u₁ C.indices := fun a₁ u₁ heq ↦
      ⟨(hpf a₁ u₁ heq).1, fun z hz ↦ (System.le_iff.mp ht''t).2.2 ((hpf a₁ u₁ heq).2 hz)⟩
    exact ih β hβ n hp₁ hq'' ht'' (fun z hz hzq ↦ hred z hz (hzq.trans hq''q))
      hR p_full hp_full hmt_u''

end PairIter

end TopologyByExample.Forcing.CaptureWideModels
