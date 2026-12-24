/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.PairPureLimit
public import TopologyByExample.Forcing.CaptureWideModels.LimitInduced

/-!
# Statement 2 rank descent for induced generics at `cf(δ) = ω` limits

Specializes `PairIter.AntichainRank` (`PairPureLimit.lean`) to prove the exact
density step of Statement 2 (`notes/forcing/eight-models/extensions.md`
lines 468–485):

Given a maximal antichain `A` of a model order `I₀.poset` admitting an
`AntichainRank` along a cofinal sequence `seq : ℕ → δ`, and a condition
`p_act` in an actual `I₁.poset` whose restriction to `seq n` is compatible
with the `I₀`-prefix under an embedding `emb : B₀ ↪ B₁` (or any coordinate
interpretation `interp`) and whose tail above `seq n` matches a model pattern
`t`, well-founded induction on `γ : Ordinal` produces a strengthening
`p' ≤ p_act` in `I₁.poset` and a member `w ∈ A` compatible with `p'`.

In particular, combining with `LimitCutProofs.exists_cut_above_clashes` yields
`LimitStat2.dense_hit_antichain_cf_omega`: every condition `p_act ∈ I₁.poset.P`
has a strengthening compatible with the image of a member of `A`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureVertices CaptureStart
open CaptureIteration CaptureIteration.Plan CaptureTheta

variable {M : CTM.{u}} {C : Plan M.carrier true} {B₀ B₁ : ForcingPoset M.carrier}
  {δ f₀ f₁ : ZFSet.{u}}

namespace PairIter

/-- Helper: downward closure of `AntichainRank` in the prefix condition `q`. -/
theorem antichainRank_down (I₀ : PairIter C B₀ f₀ δ) (seq : ℕ → ZFSet.{u})
    (hseq : ∀ n, seq n ∈ δ) (A : ZFSet.{u})
    {γ : Ordinal.{u}} {n : ℕ} {q₁ q₂ t : ZFSet.{u}}
    (hle : (I₀.stage (seq n) (hseq n)).poset.Le q₂ q₁)
    (hR : AntichainRank I₀ seq hseq A γ n q₁ t) :
    AntichainRank I₀ seq hseq A γ n q₂ t := by
  induction γ using Ordinal.limitRecOn generalizing n q₁ q₂ t with
  | zero =>
    rw [AntichainRank, Ordinal.limitRecOn_zero] at hR ⊢
    exact fun q' hq' hq'2 t' ht' ht't ↦ hR q' hq' (hq'2.trans hle) t' ht' ht't
  | add_one β _ =>
    rw [AntichainRank, Ordinal.limitRecOn_add_one] at hR ⊢
    exact fun q' hq' hq'2 t' ht' ht't ↦ hR q' hq' (hq'2.trans hle) t' ht' ht't
  | limit lam hlim _ =>
    rw [AntichainRank, Ordinal.limitRecOn_limit _ _ _ _ hlim] at hR ⊢
    exact fun q' hq' hq'2 t' ht' ht't ↦ hR q' hq' (hq'2.trans hle) t' ht' ht't

set_option linter.longDeclaration false in
/-- Statement 2 density theorem at a `cf(δ) = ω` limit cut:
starting from any actual condition `p_act ∈ I₁.poset.P` and any cut `seq n`
above all guide disagreements between `p_act` and the model pattern `t`,
well-founded descent along `AntichainRank` produces a member `w ∈ A` and a
common strengthening `p_fin ∈ I₁.poset.P` of `p_act` and the image of `w`
under `padGraph I₀ I₁ emb.fn`. -/
theorem dense_hit_antichain_cf_omega (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ)
    (emb : CompleteEmbedding B₀ B₁)
    (h0 : (∅ : ZFSet.{u}) ∈ δ) (hlim : ∀ j ∈ δ, insert j j ∈ δ)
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
    {A : ZFSet.{u}} {γ : Ordinal.{u}} {n : ℕ}
    {q t p_act : ZFSet.{u}}
    (hq : q ∈ (I₀.stage (seq n) (hseq n)).poset.P)
    (ht : t ∈ (C.sys.tail (I₀.stage (seq n) (hseq n)).mem).P)
    (hp_act : p_act ∈ I₁.poset.P)
    (hred : ∀ z ∈ (I₀.stage (seq n) (hseq n)).poset.P,
      (I₀.stage (seq n) (hseq n)).poset.Le z q →
      ∀ a₁ u₁, p_act = ZFSet.pair a₁ u₁ →
        (I₁.stage (seq n) (hseq n)).poset.Compat
          (apply (padGraph (I₀.stage (seq n) (hseq n)) (I₁.stage (seq n) (hseq n)) emb.fn) z)
          (ZFSet.pair a₁ (restrict u₁ (seq n))))
    (hmatch : ∀ a₁ u₁, p_act = ZFSet.pair a₁ u₁ →
      CaptureIteration.Plan.Matches (seq n) δ t u₁ C.indices)
    (hrank : AntichainRank I₀ seq hseq A γ n q t) :
    ∃ p_fin ∈ I₁.poset.P, I₁.poset.Le p_fin p_act ∧
      ∃ w ∈ A, I₁.poset.Le p_fin (apply (padGraph I₀ I₁ emb.fn) w) := by
  have _ := h0; have _ := hlim
  obtain ⟨a₁, ha₁, u₁, hu₁, rfl⟩ := ZFSet.mem_prod.mp hp_act
  have hp₁ : ZFSet.pair a₁ (restrict u₁ (seq n)) ∈ (I₁.stage (seq n) (hseq n)).poset.P :=
    ZFSet.pair_mem_prod.mpr ⟨ha₁, mem_pool.mpr ((mem_pool.mp hu₁).cut
      (I₁.stage (seq n) (hseq n)).mem)⟩
  obtain ⟨w, hwA, p_fin, hp_fin, hpw, hpa⟩ :=
    rank_descent_predense I₀ I₁ emb seq hseq hstep hmono hcompat_ih hred_ih n hp₁ hq ht
      (fun z hz hzq ↦ hred z hz hzq a₁ u₁ rfl) hrank (ZFSet.pair a₁ u₁) hp_act
      (fun _ _ heq ↦ by
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        exact ⟨rfl, hmatch _ _ rfl⟩)
  exact ⟨p_fin, hp_fin, hpa, w, hwA, hpw⟩

/-- Statement 2 corollary: given a maximal antichain `A` of `I₀.poset` and a
condition `p_act = (a₁, u₁) ∈ I₁.poset.P` agreeing with a model pattern `t`
above `seq n` where `AntichainRank` holds at the `I₀`-prefix, the set of
conditions in `I₁.poset` forcing compatibility with a member of `A` is met
below `p_act` even when the pattern `t` is only known to be coherent with
`u₁` up to finitely many clashes (supplied by `exists_cut_above_clashes`). -/
theorem dense_hit_of_clashes_cf_omega (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ)
    (emb : CompleteEmbedding B₀ B₁)
    (h0 : (∅ : ZFSet.{u}) ∈ δ) (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ n, seq n ∈ δ)
    (hstep : ∀ n, seq n ⊆ seq (n + 1))
    (hcof : ∀ j ∈ δ, ∃ n : ℕ, j ∈ seq n)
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
    {A : ZFSet.{u}} {a₁ u₁ : ZFSet.{u}} (ha₁ : a₁ ∈ B₁.P) (hu₁ : u₁ ∈ C.pool δ)
    (hrank_at : ∀ n : ℕ, ∀ t ∈ (C.sys.tail (I₀.stage (seq n) (hseq n)).mem).P,
      CaptureIteration.Plan.Matches (seq n) δ t u₁ C.indices →
      ∃ q ∈ (I₀.stage (seq n) (hseq n)).poset.P, ∃ γ : Ordinal.{u},
        (∀ z ∈ (I₀.stage (seq n) (hseq n)).poset.P,
          (I₀.stage (seq n) (hseq n)).poset.Le z q →
          (I₁.stage (seq n) (hseq n)).poset.Compat
            (apply (padGraph (I₀.stage (seq n) (hseq n)) (I₁.stage (seq n) (hseq n)) emb.fn) z)
            (ZFSet.pair a₁ (restrict u₁ (seq n)))) ∧
        AntichainRank I₀ seq hseq A γ n q t)
    {s_pat : ZFSet.{u}} (hs_pat : s_pat ∈ (C.sys.poset C.sys.coords).P)
    (hdom_u : dom (guide u₁ C.indices) ⊆ dom s_pat) :
    ∃ p_fin ∈ I₁.poset.P, I₁.poset.Le p_fin (ZFSet.pair a₁ u₁) ∧
      ∃ w ∈ A, I₁.poset.Le p_fin (apply (padGraph I₀ I₁ emb.fn) w) := by
  have hs_mem := (System.mem_poset.mp hs_pat).1
  have hfin : (clashes (guide u₁ C.indices) s_pat).Finite :=
    C.sys.coherent (mem_pool.mp hu₁).pattern hs_mem
  have hsub : ∀ k ∈ clashes (guide u₁ C.indices) s_pat, k ∈ δ := by
    rintro k ⟨x, _, hkx, _, _⟩
    exact (mem_pool.mp hu₁).bound (Filling.pair_mem_pairSep.mp hkx).1
  have hbound : ∀ (S : Set ZFSet.{u}), S.Finite → (∀ k ∈ S, k ∈ δ) →
      ∃ n : ℕ, ∀ k ∈ S, k ∈ seq n := by
    intro S hS
    induction S, hS using Set.Finite.induction_on with
    | empty =>
      intro _; exact ⟨0, fun _ h ↦ h.elim⟩
    | @insert x s _ _ ih =>
      intro hs
      obtain ⟨n₁, h1⟩ := ih fun k hk ↦ hs k (.inr hk)
      obtain ⟨n₂, h2⟩ := hcof x (hs x (.inl rfl))
      have hmono_seq : ∀ {a b : ℕ}, a ≤ b → seq a ⊆ seq b := by
        intro a b hab
        induction b, hab using Nat.le_induction with
        | base => exact fun _ h ↦ h
        | succ b _ ih' => exact fun z hz ↦ hstep b (ih' hz)
      refine ⟨max n₁ n₂, fun k hk ↦ ?_⟩
      rcases hk with rfl | hks
      · exact hmono_seq (Nat.le_max_right n₁ n₂) h2
      · exact hmono_seq (Nat.le_max_left n₁ n₂) (h1 k hks)
  obtain ⟨n, hn⟩ := hbound _ hfin hsub
  let t := restrict s_pat (C.κ \ seq n)
  have ht_mem : t ∈ (C.sys.tail (I₀.stage (seq n) (hseq n)).mem).P :=
    C.sys.restriction (E := C.κ) (F := C.κ \ seq n) (hE := C.sys.coords)
      (hF := sdiff_mem C.sys.coords (I₀.stage (seq n) (hseq n)).mem)
      (System.mem_poset.mpr ⟨hs_mem, fun l hl ↦ C.sys.dom_subset hs_mem hl⟩)
  have hmt : CaptureIteration.Plan.Matches (seq n) δ t u₁ C.indices := by
    intro z hz
    obtain ⟨hzg, k, hk, y, heq⟩ := mem_restrict.mp hz
    obtain ⟨hkδ, hkn⟩ := ZFSet.mem_sdiff.mp hk
    have hky : ZFSet.pair k y ∈ guide u₁ C.indices := heq ▸ hzg
    have hks : k ∈ dom s_pat := hdom_u (mem_dom.mpr ⟨y, hky⟩)
    obtain ⟨y', hy'⟩ := mem_dom.mp hks
    have hy_eq : y = y' := by
      by_contra hne
      exact hkn (hn k ⟨y, y', hky, hy', hne⟩)
    subst hy_eq
    exact heq ▸ pair_mem_restrict.mpr ⟨hy', ZFSet.mem_sdiff.mpr ⟨I₀.sub hkδ, hkn⟩⟩
  obtain ⟨q, hq, γ, hred, hrank⟩ := hrank_at n t ht_mem hmt
  exact dense_hit_antichain_cf_omega I₀ I₁ emb h0 hlim seq hseq hstep hmono hcompat_ih hred_ih
    hq ht_mem (ZFSet.pair_mem_prod.mpr ⟨ha₁, hu₁⟩)
    (fun z hz hzq _ _ heq ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact hred z hz hzq)
    (fun _ _ heq ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact hmt)
    hrank

end PairIter

end TopologyByExample.Forcing.CaptureWideModels
