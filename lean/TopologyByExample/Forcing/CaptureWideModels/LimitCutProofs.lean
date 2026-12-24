/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.PairLimitEmbed

/-!
# Clash-free cut arguments for `PairIter` at limit ordinals

Because condition guides lie in `CapturePatterns.patterns`, any two valid
conditions `u, v ∈ C.pool δ` have only finitely many guide disagreements
(`System.coherent`). At any nonzero limit ordinal `δ ⊆ C.κ`, this discharges
two core obligations from `notes/forcing/eight-models/extensions.md`
(lines 102–107, 437–441) unconditionally, without any global `hagree_pair`
assumption:

1. `PairIter.exists_cut_above_clashes`: finds `j ∈ δ` strictly above every
   clash between `guide u C.indices` and `guide v C.indices`.
2. `PairIter.compat_of_prefix_compat`: if `(a, u ↾ j)` and `(b, v ↾ j)` are
   compatible in `I.stage j hj` for a cut `j ∈ δ` above all clashes, then
   `(a, u)` and `(b, v)` are compatible in `I` (via `splice_le` and
   `compat_of_guide_agree`).
3. `PairIter.incompat_pres_limit`: preserves incompatibility along `padGraph`
   at any nonzero limit ordinal `δ` from the same property at all earlier
   cuts `j ∈ δ`.
4. `PairIter.mem_generic_iff_cuts_of_prefix` and
   `PairIter.mem_generic_of_coord_tests`: unconditional generic-membership
   criterion at limits (replacing `hagree_pair` in `LimitCodes`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureIteration CaptureIteration.Plan CaptureTheta

variable {M : CTM.{u}} {C : Plan M.carrier true} {B B₀ B₁ : ForcingPoset M.carrier}
  {δ j f f₀ f₁ a b u v : ZFSet.{u}} {G : Set ZFSet.{u}}

namespace PairIter

/-- Given two valid conditions `u, v ∈ C.pool δ` at a nonzero limit ordinal `δ`,
there exists a cut `j ∈ δ` strictly above every coordinate where their guides
disagree. -/
theorem exists_cut_above_clashes (I : PairIter C B f δ)
    (h0 : (∅ : ZFSet.{u}) ∈ δ) (hlim : ∀ k ∈ δ, insert k k ∈ δ)
    (hu : C.Valid δ u) (hv : C.Valid δ v) :
    ∃ j ∈ δ, ∀ k x y, k ∉ j →
      ZFSet.pair k x ∈ guide u C.indices → ZFSet.pair k y ∈ guide v C.indices → x = y := by
  have hfin : (clashes (guide u C.indices) (guide v C.indices)).Finite :=
    C.sys.coherent hu.pattern hv.pattern
  have hsub : ∀ k ∈ clashes (guide u C.indices) (guide v C.indices), k ∈ δ := by
    rintro k ⟨x, _, hkx, _, _⟩
    exact hu.bound (Filling.pair_mem_pairSep.mp hkx).1
  have hord1 : (insert δ δ).IsOrdinal :=
    ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr
      ⟨fun x hx z hz ↦ (ZFSet.mem_insert_iff.mp hx).elim
          (fun h ↦ ZFSet.mem_insert_of_mem _ (h ▸ hz))
          (fun h ↦ ZFSet.mem_insert_of_mem _ (I.ord.isTransitive x h hz)),
       fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ I.ord) (fun h ↦ I.ord.mem h)⟩
  have hmax : ∀ {p q : ZFSet.{u}}, p ∈ δ → q ∈ δ → p ⊆ q ∨ q ⊆ p := fun {p q} hp hq ↦ by
    rcases (I.ord.mem hp).mem_trichotomous (I.ord.mem hq) with h | h | h
    · exact .inl ((I.ord.mem hq).isTransitive p h)
    · exact .inl (h ▸ fun _ hz ↦ hz)
    · exact .inr ((I.ord.mem hp).isTransitive q h)
  have hbound : ∀ (S : Set ZFSet.{u}), S.Finite → (∀ k ∈ S, k ∈ δ) →
      ∃ j ∈ δ, ∀ k ∈ S, k ∈ j := by
    intro S hS
    induction S, hS using Set.Finite.induction_on with
    | empty =>
      intro _; exact ⟨∅, h0, fun _ h ↦ h.elim⟩
    | @insert x s _ _ ih =>
      intro hs
      obtain ⟨j, hj, hjs⟩ := ih fun k hk ↦ hs k (.inr hk)
      have hx : x ∈ δ := hs x (.inl rfl)
      have hx1 : insert x x ∈ δ := hlim x hx
      rcases hmax hx1 hj with hle | hle
      · refine ⟨j, hj, fun k hk ↦ ?_⟩
        rcases hk with rfl | hks
        · exact hle (ZFSet.mem_insert k k)
        · exact hjs k hks
      · refine ⟨insert x x, hx1, fun k hk ↦ ?_⟩
        rcases hk with rfl | hks
        · exact ZFSet.mem_insert k k
        · exact hle (hjs k hks)
  let _ := hord1
  obtain ⟨j, hj, hjb⟩ := hbound _ hfin hsub
  refine ⟨j, hj, fun k x y hnj hkx hky ↦ ?_⟩
  by_contra hne
  exact hnj (hjb k ⟨x, y, hkx, hky, hne⟩)

/-- Helper: guide of `splice δ j u r` at `k` equals `guide r` below `j` and
`guide u` outside `j`. -/
private theorem pair_mem_guide_splice (_I : PairIter C B f δ) (_hj : j ∈ δ)
    {r : ZFSet.{u}} (hu : C.Valid δ u) (hr : C.Valid j r) {k x : ZFSet.{u}} :
    ZFSet.pair k x ∈ guide (splice δ j u r) C.indices ↔
      (k ∈ j ∧ ZFSet.pair k x ∈ guide r C.indices) ∨
      (k ∉ j ∧ ZFSet.pair k x ∈ guide u C.indices) := by
  constructor
  · intro hk
    obtain ⟨hx, ξ, hkξ⟩ := pair_mem_guide.mp hk
    rcases ZFSet.mem_union.mp hkξ with hkr | hku
    · have hkj : k ∈ j := hr.bound (mem_dom.mpr ⟨_, hkr⟩)
      exact .inl ⟨hkj, pair_mem_guide.mpr ⟨hx, ξ, hkr⟩⟩
    · obtain ⟨hku', l, hl, _, he⟩ := mem_restrict.mp hku
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
      have hnj : k ∉ j := (ZFSet.mem_sdiff.mp hl).2
      exact .inr ⟨hnj, pair_mem_guide.mpr ⟨hx, ξ, hku'⟩⟩
  · rintro (⟨_, hk⟩ | ⟨hnj, hk⟩)
    · obtain ⟨hx, ξ, hkξ⟩ := pair_mem_guide.mp hk
      exact pair_mem_guide.mpr ⟨hx, ξ, ZFSet.mem_union.mpr (.inl hkξ)⟩
    · obtain ⟨hx, ξ, hkξ⟩ := pair_mem_guide.mp hk
      have hkd : k ∈ dom u := mem_dom.mpr ⟨_, hkξ⟩
      exact pair_mem_guide.mpr ⟨hx, ξ, ZFSet.mem_union.mpr (.inr
        (pair_mem_restrict.mpr ⟨hkξ, ZFSet.mem_sdiff.mpr ⟨hu.bound hkd, hnj⟩⟩))⟩

/-- If a cut `j ∈ δ` lies strictly above all clashes between `guide u` and
`guide v`, and the restricted conditions `(a, u ↾ j)` and `(b, v ↾ j)` are
compatible in `I.stage j hj`, then `(a, u)` and `(b, v)` are compatible in `I`. -/
theorem compat_of_prefix_compat (I : PairIter C B f δ)
    (hj : j ∈ δ) (ha : a ∈ B.P) (hb : b ∈ B.P)
    (hu : C.Valid δ u) (hv : C.Valid δ v)
    (hagree_tail : ∀ k x y, k ∉ j →
      ZFSet.pair k x ∈ guide u C.indices → ZFSet.pair k y ∈ guide v C.indices → x = y)
    (hcomp : (I.stage j hj).poset.Compat
      (ZFSet.pair a (restrict u j)) (ZFSet.pair b (restrict v j))) :
    I.poset.Compat (ZFSet.pair a u) (ZFSet.pair b v) := by
  let J := I.stage j hj
  obtain ⟨w₀, hw₀P, hw₀u, hw₀v⟩ := hcomp
  obtain ⟨c, hc, r, hrP, rfl⟩ := ZFSet.mem_prod.mp hw₀P
  have hrv : C.Valid j r := mem_pool.mp hrP
  have hca : B.Le c a := (J.le_iff.mp hw₀u).2.2.2.2.1
  have hcb : B.Le c b := (J.le_iff.mp hw₀v).2.2.2.2.1
  have hru : PairExtends f c r (restrict u j) := (J.le_iff.mp hw₀u).2.2.2.2.2
  have hrv_e : PairExtends f c r (restrict v j) := (J.le_iff.mp hw₀v).2.2.2.2.2
  have hsub : j ⊆ δ := I.ord.isTransitive j hj
  obtain ⟨hsu_v, hsu_ext⟩ := I.splice_le J hsub hc hu hru hrv
  obtain ⟨hsv_v, hsv_ext⟩ := I.splice_le J hsub hc hv hrv_e hrv
  have hagree_all : ∀ k x y,
      ZFSet.pair k x ∈ guide (splice δ j u r) C.indices →
      ZFSet.pair k y ∈ guide (splice δ j v r) C.indices → x = y := by
    intro k x y hx hy
    rcases (I.pair_mem_guide_splice hj hu hrv).mp hx with ⟨hkj, hrx⟩ | ⟨hnj, hux⟩ <;>
    rcases (I.pair_mem_guide_splice hj hv hrv).mp hy with ⟨hkj', hry⟩ | ⟨hnj', hvy⟩
    · exact (C.sys.function hrv.pattern).2 k x y hrx hry
    · exact (hnj' hkj).elim
    · exact (hnj hkj').elim
    · exact hagree_tail k x y hnj hux hvy
  obtain ⟨w, hwP, hwu, hwv⟩ :=
    I.compat_of_guide_agree (B.le_refl c hc) (B.le_refl c hc) hsu_v hsv_v hagree_all
  have h1 : I.poset.Le (ZFSet.pair c (splice δ j u r)) (ZFSet.pair a u) :=
    I.le_iff.mpr ⟨hc, mem_pool.mpr hsu_v, ha, mem_pool.mpr hu, hca, hsu_ext⟩
  have h2 : I.poset.Le (ZFSet.pair c (splice δ j v r)) (ZFSet.pair b v) :=
    I.le_iff.mpr ⟨hc, mem_pool.mpr hsv_v, hb, mem_pool.mpr hv, hcb, hsv_ext⟩
  exact ⟨w, hwP, hwu.trans h1, hwv.trans h2⟩

/-- Preservation of incompatibility along `padGraph` at any nonzero limit
ordinal `δ` follows immediately from the same property at all earlier cuts
`j ∈ δ` (using `exists_cut_above_clashes` and `compat_of_prefix_compat`). -/
theorem incompat_pres_limit (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ)
    (emb : CompleteEmbedding B₀ B₁)
    (h0 : (∅ : ZFSet.{u}) ∈ δ) (hlim : ∀ k ∈ δ, insert k k ∈ δ)
    (hih : ∀ j (hj : j ∈ δ), ∀ x ∈ (I₀.stage j hj).poset.P, ∀ y ∈ (I₀.stage j hj).poset.P,
      ¬ (I₀.stage j hj).poset.Compat x y →
      ¬ (I₁.stage j hj).poset.Compat
        (apply (padGraph (I₀.stage j hj) (I₁.stage j hj) emb.fn) x)
        (apply (padGraph (I₀.stage j hj) (I₁.stage j hj) emb.fn) y)) :
    ∀ x ∈ I₀.poset.P, ∀ y ∈ I₀.poset.P,
      ¬ I₀.poset.Compat x y →
      ¬ I₁.poset.Compat (apply (padGraph I₀ I₁ emb.fn) x)
        (apply (padGraph I₀ I₁ emb.fn) y) := by
  intro x hx y hy hnc hcomp₁
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hy
  have huv := mem_pool.mp hu
  have hvv := mem_pool.mp hv
  obtain ⟨j, hj, hagree⟩ := I₀.exists_cut_above_clashes h0 hlim huv hvv
  rw [apply_padGraph I₀ I₁ emb ha hu, apply_padGraph I₀ I₁ emb hb hv] at hcomp₁
  obtain ⟨z, hz, hzx, hzy⟩ := hcomp₁
  obtain ⟨c, hc, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
  have hjM : j ∈ M.carrier := TransitiveModel.trans I₀.mem hj
  have hordj : j.IsOrdinal := I₀.ord.mem hj
  have huj : restrict u j ∈ C.pool j := mem_pool.mpr (huv.cut hjM)
  have hvj : restrict v j ∈ C.pool j := mem_pool.mpr (hvv.cut hjM)
  have hwj : restrict w j ∈ C.pool j := mem_pool.mpr ((mem_pool.mp hw).cut hjM)
  have h1 := I₁.le_iff.mp hzx
  have h2 := I₁.le_iff.mp hzy
  have hcomp_j₁ : (I₁.stage j hj).poset.Compat
      (apply (padGraph (I₀.stage j hj) (I₁.stage j hj) emb.fn) (ZFSet.pair a (restrict u j)))
      (apply (padGraph (I₀.stage j hj) (I₁.stage j hj) emb.fn) (ZFSet.pair b (restrict v j))) := by
    rw [apply_padGraph (I₀.stage j hj) (I₁.stage j hj) emb ha huj,
        apply_padGraph (I₀.stage j hj) (I₁.stage j hj) emb hb hvj]
    refine ⟨ZFSet.pair c (restrict w j), ZFSet.pair_mem_prod.mpr ⟨hc, hwj⟩,
      (I₁.stage j hj).le_iff.mpr ⟨hc, hwj, apply_mem_codomain emb.isFunc ha, huj, h1.2.2.2.2.1,
        h1.2.2.2.2.2.cut (mem_pool.mp hw).fn huv.fn hordj⟩,
      (I₁.stage j hj).le_iff.mpr ⟨hc, hwj, apply_mem_codomain emb.isFunc hb, hvj, h2.2.2.2.2.1,
        h2.2.2.2.2.2.cut (mem_pool.mp hw).fn hvv.fn hordj⟩⟩
  have hcomp_j₀ : (I₀.stage j hj).poset.Compat
      (ZFSet.pair a (restrict u j)) (ZFSet.pair b (restrict v j)) := by
    by_contra hnc_j
    exact hih j hj _ (ZFSet.pair_mem_prod.mpr ⟨ha, huj⟩)
      _ (ZFSet.pair_mem_prod.mpr ⟨hb, hvj⟩) hnc_j hcomp_j₁
  exact hnc (I₀.compat_of_prefix_compat hj ha hb huv hvv hagree hcomp_j₀)

/-- Unconditional prefix characterization of generic membership at a nonzero
limit ordinal `δ`: a condition `(a, u) ∈ I.poset.P` belongs to `G` iff every
proper prefix `(a, restrict u j)` (`j ∈ δ`) belongs to `G`. -/
theorem mem_generic_iff_cuts_of_prefix (I : PairIter C B f δ)
    (h0 : (∅ : ZFSet.{u}) ∈ δ) (hlim : ∀ k ∈ δ, insert k k ∈ δ)
    (hG : IsGeneric I.poset G) (ha : a ∈ B.P) (hu : u ∈ C.pool δ) :
    ZFSet.pair a u ∈ G ↔ ∀ j ∈ δ, ZFSet.pair a (restrict u j) ∈ G := by
  have huv := mem_pool.mp hu
  constructor
  · intro hpG j hj
    have hres_v : C.Valid δ (restrict u j) :=
      (huv.cut (TransitiveModel.trans I.mem hj)).mono (I.ord.isTransitive j hj)
    exact hG.upward hpG (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hres_v⟩)
      (I.le_iff.mpr ⟨ha, hu, ha, mem_pool.mpr hres_v, B.le_refl a ha,
        I.extends_of_subset ha huv hres_v (fun _ h ↦ (mem_restrict.mp h).1)⟩)
  · intro hpre
    have hD_m : ZFSet.sep (fun q ↦ I.poset.Le q (ZFSet.pair a u) ∨
        ¬ I.poset.Compat q (ZFSet.pair a u)) I.poset.P ∈ M.carrier := by
      have _ := I.poset.P_mem; have _ := I.poset.le_mem
      have _ := TransitiveModel.trans I.poset.P_mem (ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩)
      exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def I.poset, compat_def I.poset])
        I.poset.P_mem
    obtain ⟨q, hqG, hqD⟩ := hG.meets_dense _ hD_m fun r hr ↦ by
      by_cases hc : I.poset.Compat r (ZFSet.pair a u)
      · obtain ⟨w, hw, hwr, hwu⟩ := hc
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl hwu⟩, hwr⟩
      · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hc⟩, I.poset.le_refl r hr⟩
    rcases (ZFSet.mem_sep.mp hqD).2 with hle | hnc
    · exact hG.upward hqG (ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩) hle
    · exfalso
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hqG)
      have hvv := mem_pool.mp hv
      obtain ⟨j, hj, hagree⟩ := I.exists_cut_above_clashes h0 hlim huv hvv
      obtain ⟨w, hwG, hwu, hwv⟩ := hG.directed (hpre j hj) hqG
      obtain ⟨c, hc, r, hr, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hwG)
      have hjM : j ∈ M.carrier := TransitiveModel.trans I.mem hj
      have hordj : j.IsOrdinal := I.ord.mem hj
      have huj : restrict u j ∈ C.pool j := mem_pool.mpr (huv.cut hjM)
      have hvj : restrict v j ∈ C.pool j := mem_pool.mpr (hvv.cut hjM)
      have hrj : restrict r j ∈ C.pool j := mem_pool.mpr ((mem_pool.mp hr).cut hjM)
      have h1 := I.le_iff.mp hwu
      have h2 := I.le_iff.mp hwv
      have hcomp_j : (I.stage j hj).poset.Compat
          (ZFSet.pair a (restrict u j)) (ZFSet.pair b (restrict v j)) :=
        ⟨ZFSet.pair c (restrict r j), ZFSet.pair_mem_prod.mpr ⟨hc, hrj⟩,
          (I.stage j hj).le_iff.mpr ⟨hc, hrj, ha, huj, h1.2.2.2.2.1,
            by
              have hc' := h1.2.2.2.2.2.cut (mem_pool.mp hr).fn (huv.cut hjM).fn hordj
              rwa [(huv.cut hjM).cut_eq (fun _ x ↦ x)] at hc'⟩,
          (I.stage j hj).le_iff.mpr ⟨hc, hrj, hb, hvj, h2.2.2.2.2.1,
            h2.2.2.2.2.2.cut (mem_pool.mp hr).fn hvv.fn hordj⟩⟩
      exact hnc (by
        have hc' := I.compat_of_prefix_compat hj hb ha hvv huv
          (fun k x y hnj hkx hky ↦ (hagree k y x hnj hky hkx).symm)
          (by obtain ⟨w, hw, hw1, hw2⟩ := hcomp_j; exact ⟨w, hw, hw2, hw1⟩)
        obtain ⟨w, hw, hw1, hw2⟩ := hc'
        exact ⟨w, hw, hw1, hw2⟩)

/-- Full transfinite induction on `δ`: given the single-step membership test at
every coordinate `k ∈ δ`, a condition `(a, u) ∈ I.poset.P` belongs to `G` iff
its base part `(a, ∅)` belongs to `G` and every coordinate `k ∈ dom u` passes
the single-step test. -/
theorem mem_generic_of_coord_tests (I : PairIter C B f δ)
    (hG : IsGeneric I.poset G) (ha : a ∈ B.P) (hu : u ∈ C.pool δ)
    (hbase : ZFSet.pair a ∅ ∈ G)
    (hsucc : ∀ k ∈ δ,
      ZFSet.pair a (restrict u k) ∈ G → ZFSet.pair a (restrict u (insert k k)) ∈ G) :
    ZFSet.pair a u ∈ G := by
  have huv := mem_pool.mp hu
  have hind : ∀ j ∈ insert δ δ, ZFSet.pair a (restrict u j) ∈ G := by
    intro j
    induction j using ZFSet.mem_wf.induction with
    | h j ih =>
      intro hj_mem
      have hsub : j ⊆ δ := (ZFSet.mem_insert_iff.mp hj_mem).elim
        (fun h ↦ h ▸ fun _ hx ↦ hx) (fun h ↦ I.ord.isTransitive j h)
      have hord : j.IsOrdinal := (ZFSet.mem_insert_iff.mp hj_mem).elim
        (fun h ↦ h ▸ I.ord) (fun h ↦ I.ord.mem h)
      have hjM : j ∈ M.carrier := (ZFSet.mem_insert_iff.mp hj_mem).elim
        (fun h ↦ h ▸ I.mem) (fun h ↦ TransitiveModel.trans I.mem h)
      have hlt_mem : ∀ l ∈ j, l ∈ δ := fun l hl ↦ hsub hl
      have hlt_ins : ∀ l ∈ j, l ∈ insert δ δ := fun l hl ↦ ZFSet.mem_insert_of_mem _ (hlt_mem l hl)
      by_cases hne : j = ∅
      · subst hne
        have hre : restrict u ∅ = ∅ := by
          ext z; rw [mem_restrict]
          exact ⟨fun ⟨_, _, hk, _, _⟩ ↦ (ZFSet.notMem_empty _ hk).elim,
            fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
        rwa [hre]
      · by_cases hsu : ∃ k ∈ j, j = insert k k
        · obtain ⟨k, hkj, rfl⟩ := hsu
          exact hsucc k (hlt_mem k hkj) (ih k hkj (hlt_ins k hkj))
        · have h0j : (∅ : ZFSet.{u}) ∈ j := by
            by_contra h0n
            have hne_ex : ∃ x, x ∈ j := by
              by_contra h; apply hne; ext z
              exact ⟨fun hz ↦ (h ⟨z, hz⟩).elim, fun hz ↦ (ZFSet.notMem_empty _ hz).elim⟩
            obtain ⟨x, hx⟩ := hne_ex
            have : ∀ z ∈ j, z ≠ ∅ → ∃ w ∈ z, w ∈ j := fun z hz hzn ↦ by
              have hex : ∃ w, w ∈ z := by
                by_contra h; apply hzn; ext t
                exact ⟨fun ht ↦ (h ⟨t, ht⟩).elim, fun ht ↦ (ZFSet.notMem_empty _ ht).elim⟩
              obtain ⟨w, hw⟩ := hex
              exact ⟨w, hw, hord.isTransitive z hz hw⟩
            have hmin : ∃ m ∈ j, ∀ w ∈ m, w ∉ j := by
              let m := ZFSet.mem_wf.min {z : ZFSet.{u} | z ∈ j} ⟨x, hx⟩
              refine ⟨m, ZFSet.mem_wf.min_mem _ ⟨x, hx⟩, fun w hwm hmj ↦ ?_⟩
              exact ZFSet.mem_wf.not_lt_min {z : ZFSet.{u} | z ∈ j} hmj hwm
            obtain ⟨m, hm, hmn⟩ := hmin
            have hme : m = ∅ := by
              by_contra hmne
              obtain ⟨w, hwm, hwj⟩ := this m hm hmne
              exact hmn w hwm hwj
            exact h0n (hme ▸ hm)
          have hlimj : ∀ k ∈ j, insert k k ∈ j := by
            intro k hkj
            by_contra hkn
            have hnot_lt : ∀ z ∈ j, z ∈ k ∨ z = k := by
              intro z hzj
              rcases (hord.mem hkj).mem_trichotomous (hord.mem hzj) with h | h | h
              · exfalso
                have hle : insert k k ⊆ z := fun w hw ↦
                  (ZFSet.mem_insert_iff.mp hw).elim (fun h1 ↦ h1 ▸ h)
                    (fun h1 ↦ (hord.mem hzj).isTransitive k h h1)
                have hord_k1 : (insert k k).IsOrdinal :=
                  ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr
                    ⟨fun a ha b hb ↦ (ZFSet.mem_insert_iff.mp ha).elim
                        (fun h1 ↦ ZFSet.mem_insert_of_mem _ (h1 ▸ hb))
                        (fun h1 ↦ ZFSet.mem_insert_of_mem _ ((hord.mem hkj).isTransitive a h1 hb)),
                     fun a ha ↦ (ZFSet.mem_insert_iff.mp ha).elim
                        (fun h1 ↦ h1 ▸ hord.mem hkj) (fun h1 ↦ (hord.mem hkj).mem h1)⟩
                rcases hord_k1.mem_trichotomous (hord.mem hzj) with h1 | h1 | h1
                · exact hkn (hord.isTransitive z hzj h1)
                · exact hkn (h1 ▸ hzj)
                · exact (ZFSet.mem_irrefl z (hle h1)).elim
              · exact .inr h.symm
              · exact .inl h
            have heq : j = insert k k := ZFSet.ext fun z ↦
              ⟨fun hz ↦ (hnot_lt z hz).elim (ZFSet.mem_insert_of_mem _)
                (fun h ↦ h ▸ ZFSet.mem_insert _ _),
               fun hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (fun h ↦ h ▸ hkj)
                 (fun h ↦ hord.isTransitive k hkj h)⟩
            exact hsu ⟨k, hkj, heq⟩
          have huj_v : C.Valid δ (restrict u j) := (huv.cut hjM).mono hsub
          have hD_m : ZFSet.sep (fun q ↦ I.poset.Le q (ZFSet.pair a (restrict u j)) ∨
              ¬ I.poset.Compat q (ZFSet.pair a (restrict u j))) I.poset.P ∈ M.carrier := by
            have _ := I.poset.P_mem; have _ := I.poset.le_mem
            have _ := TransitiveModel.trans I.poset.P_mem
              (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr huj_v⟩)
            exact sep_mem_of_definable
              (by zfdef [CapturePatterns.le_def I.poset, compat_def I.poset])
              I.poset.P_mem
          obtain ⟨q, hqG, hqD⟩ := hG.meets_dense _ hD_m fun r hr ↦ by
            by_cases hc : I.poset.Compat r (ZFSet.pair a (restrict u j))
            · obtain ⟨w, hw, hwr, hwu⟩ := hc
              exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl hwu⟩, hwr⟩
            · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hc⟩, I.poset.le_refl r hr⟩
          rcases (ZFSet.mem_sep.mp hqD).2 with hle | hnc
          · exact hG.upward hqG (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr huj_v⟩) hle
          · exfalso
            obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hqG)
            have hvv := mem_pool.mp hv
            have hfin : (clashes (guide (restrict u j) C.indices) (guide v C.indices)).Finite :=
              C.sys.coherent huj_v.pattern hvv.pattern
            have hcl_sub : ∀ k ∈ clashes (guide (restrict u j) C.indices) (guide v C.indices),
                k ∈ j := by
              rintro k ⟨x, _, hkx, _, _⟩
              have hkd := (Filling.pair_mem_pairSep.mp hkx).1
              obtain ⟨y, hy⟩ := mem_dom.mp hkd
              exact (pair_mem_restrict.mp hy).2
            have hmaxj : ∀ {p q : ZFSet.{u}}, p ∈ j → q ∈ j → p ⊆ q ∨ q ⊆ p :=
              fun {p q} hp hq ↦ by
                rcases (hord.mem hp).mem_trichotomous (hord.mem hq) with h | h | h
                · exact .inl ((hord.mem hq).isTransitive p h)
                · exact .inl (h ▸ fun _ hz ↦ hz)
                · exact .inr ((hord.mem hp).isTransitive q h)
            have hbd : ∀ (S : Set ZFSet.{u}), S.Finite → (∀ k ∈ S, k ∈ j) →
                ∃ l ∈ j, ∀ k ∈ S, k ∈ l := by
              intro S hS; induction S, hS using Set.Finite.induction_on with
              | empty => intro _; exact ⟨∅, h0j, fun _ h ↦ h.elim⟩
              | @insert x s _ _ ihs =>
                intro hs
                obtain ⟨l, hl, hls⟩ := ihs fun k hk ↦ hs k (.inr hk)
                have hx1 : insert x x ∈ j := hlimj x (hs x (.inl rfl))
                rcases hmaxj hx1 hl with hle | hle
                · exact ⟨l, hl, fun k hk ↦ hk.elim (fun h ↦ hle (h ▸ ZFSet.mem_insert x x)) (hls k)⟩
                · exact ⟨insert x x, hx1, fun k hk ↦
                    hk.elim (fun h ↦ h ▸ ZFSet.mem_insert x x) (fun h ↦ hle (hls k h))⟩
            obtain ⟨l, hlj, hlb⟩ := hbd _ hfin hcl_sub
            have hlδ : l ∈ δ := hlt_mem l hlj
            have hlM : l ∈ M.carrier := TransitiveModel.trans I.mem hlδ
            have hordl : l.IsOrdinal := I.ord.mem hlδ
            have hpre_l : ZFSet.pair a (restrict u l) ∈ G := ih l hlj (hlt_ins l hlj)
            obtain ⟨w, hwG, hwu, hwv⟩ := hG.directed hpre_l hqG
            obtain ⟨c, hc, r, hr, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hwG)
            have hres_ul : restrict (restrict u j) l = restrict u l := by
              ext z; simp only [mem_restrict]
              constructor
              · rintro ⟨⟨hz, _⟩, k, hkl, y, he⟩; exact ⟨hz, k, hkl, y, he⟩
              · rintro ⟨hz, k, hkl, y, he⟩
                exact ⟨⟨hz, k, hord.isTransitive l hlj hkl, y, he⟩, k, hkl, y, he⟩
            have hul : restrict u l ∈ C.pool l := mem_pool.mpr (huv.cut hlM)
            have hvl : restrict v l ∈ C.pool l := mem_pool.mpr (hvv.cut hlM)
            have hrl : restrict r l ∈ C.pool l := mem_pool.mpr ((mem_pool.mp hr).cut hlM)
            have h1 := I.le_iff.mp hwu
            have h2 := I.le_iff.mp hwv
            have hcomp_l : (I.stage l hlδ).poset.Compat
                (ZFSet.pair a (restrict (restrict u j) l)) (ZFSet.pair b (restrict v l)) := by
              rw [hres_ul]
              refine ⟨ZFSet.pair c (restrict r l), ZFSet.pair_mem_prod.mpr ⟨hc, hrl⟩,
                (I.stage l hlδ).le_iff.mpr ⟨hc, hrl, ha, hul, h1.2.2.2.2.1, ?_⟩,
                (I.stage l hlδ).le_iff.mpr ⟨hc, hrl, hb, hvl, h2.2.2.2.2.1,
                  h2.2.2.2.2.2.cut (mem_pool.mp hr).fn hvv.fn hordl⟩⟩
              have hc' := h1.2.2.2.2.2.cut (mem_pool.mp hr).fn (huv.cut hlM).fn hordl
              rwa [(huv.cut hlM).cut_eq (fun _ x ↦ x)] at hc'
            refine hnc (by
              have hc' := I.compat_of_prefix_compat hlδ hb ha hvv huj_v
                (fun k x y hnl hkx hky ↦ by
                  by_contra hne
                  exact hnl (hlb k ⟨y, x, hky, hkx, Ne.symm hne⟩))
                (by obtain ⟨w, hw, hw1, hw2⟩ := hcomp_l; exact ⟨w, hw, hw2, hw1⟩)
              obtain ⟨w, hw, hw1, hw2⟩ := hc'
              exact ⟨w, hw, hw1, hw2⟩)
  have := hind δ (ZFSet.mem_insert δ δ)
  rwa [huv.cut_eq (fun _ x ↦ x)] at this

end PairIter

end TopologyByExample.Forcing.CaptureWideModels
