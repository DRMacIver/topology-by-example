/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.Poset
public import TopologyByExample.Forcing.TreePoset.Model
import TopologyByExample.Forcing.TreePoset.Params
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# Meeting a dense set while guessing along a ladder

Let `N` be a countable elementary submodel with height `δ ∈ E`. A condition `p ∈ N` can be extended
to a member `q ∈ N` of a dense set of `N` such that, for finitely many given colourings `f ∈ N`,
all new values of the function for `f` at the ladder of `δ` are those of `f`. For this we find an
ordinal `b ∈ N` closed under the function bounding the extensions of `p` in the dense set which
contain a given finite set of triples. The ladder of `δ` has only finitely many points below `b`,
and we prescribe the values there.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel PPointLimit IndependentSplitting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E L p q Φ D θ N β γ F : ZFSet.{u}}

/-- The points occurring in the triples of a set are elements of `β`. -/
@[expose]
def Low (β q : ZFSet.{u}) : Prop :=
  ∀ f c, ZFSet.pair f c ∈ q → ∀ y k, c = ZFSet.pair y k → y ∈ β

private theorem pureDelta0_low (i j : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Low (ρ i) (ρ j)) :=
  .ball_pair_mem j (.ball_pair 0 (PureDelta0.mem 1 (i + 4)))

/-- Extensions of `p` containing given finite sets of triples below `γ` exist below `β`. -/
private def Bounds (F D p γ β : ZFSet.{u}) : Prop :=
  ∀ t ∈ F, Low γ t → (∃ q ∈ D, p ⊆ q ∧ t ⊆ q) → ∃ q ∈ D, p ⊆ q ∧ t ⊆ q ∧ Low β q

private theorem pureDelta0_bounds (F D p γ β : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Bounds (ρ F) (ρ D) (ρ p) (ρ γ) (ρ β)) :=
  .ball F ((pureDelta0_low (γ + 1) 0).imp
    ((PureDelta0.bex (D + 1) ((PureDelta0.subset (p + 2) 0).and (PureDelta0.subset 1 0))).imp
      (.bex (D + 1) ((PureDelta0.subset (p + 2) 0).and ((PureDelta0.subset 1 0).and
        (pureDelta0_low (β + 2) 0))))))

private theorem exists_bounds (S : System V E L) (hD : D ∈ V)
    (hDs : D ⊆ conds V (param (aleph1In V) E L)) (hp : p ∈ V) (hΦ : Φ ∈ V)
    (hΦc : IsCountableIn V Φ) (hγ : γ ∈ aleph1In V) : ∃ β ∈ aleph1In V,
      Bounds (b3FinSubsetsIn V (ZFSet.prod Φ (ZFSet.prod (aleph1In V) ZFSet.omega))) D p γ β := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hγV := trans h1 hγ
  have hA : ZFSet.prod Φ (ZFSet.prod γ ZFSet.omega) ∈ V := prod_mem hΦ (prod_mem hγV hω)
  have hAc := isCountableIn_prod hΦ (prod_mem hγV hω) hΦc
    (isCountableIn_prod hγV hω (isCountableIn_of_mem_aleph1In hγ) isCountableIn_omega)
  have hI := isCountableIn_nsvFinSubsetsIn hA hAc
  let R (t β : ZFSet.{u}) := (∃ q ∈ D, p ⊆ q ∧ t ⊆ q) → ∃ q ∈ D, p ⊆ q ∧ t ⊆ q ∧ Low β q
  have hR : Definable2 V R := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∃ q ∈ ρ 2, ρ 3 ⊆ q ∧ ρ 0 ⊆ q) →
        ∃ q ∈ ρ 2, ρ 3 ⊆ q ∧ ρ 0 ⊆ q ∧ Low (ρ 1) q) :=
      (PureDelta0.bex 2 ((PureDelta0.subset 4 0).and (PureDelta0.subset 1 0))).imp
        (.bex 2 ((PureDelta0.subset 4 0).and ((PureDelta0.subset 1 0).and (pureDelta0_low 2 0))))
    exact (h.toDefinable2 (M := V) [D, p] (by simp [hD, hp])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨β, hβ, hb⟩ := exists_countable_bound (nsvFinSubsetsIn_mem hA) hI hR fun t _ ↦ by
    by_cases h : ∃ q ∈ D, p ⊆ q ∧ t ⊆ q
    · obtain ⟨q, hq, h₁, h₂⟩ := h
      obtain ⟨β, hβ, h₃⟩ := S.exists_height (hDs hq)
      exact ⟨β, hβ, fun _ ↦ ⟨q, hq, h₁, h₂, fun f c h y k he ↦ h₃ f y k (by subst he; exact h)⟩⟩
    · exact ⟨_, zero_mem_aleph1, fun h' ↦ (h h').elim⟩
  refine ⟨β, hβ, fun t ht hl h ↦ ?_⟩
  obtain ⟨htV, hts, htf⟩ := (mem_b3FinSubsetsIn (prod_mem hΦ (prod_mem h1 hω))).mp ht
  obtain ⟨β', hβ', h'⟩ := hb t ((mem_nsvFinSubsetsIn hA).mpr ⟨htV, fun z hz ↦ by
    obtain ⟨f, hf, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hts hz)
    obtain ⟨y, hy, k, hk, rfl⟩ := ZFSet.mem_prod.mp hc
    exact ZFSet.pair_mem_prod.mpr ⟨hf, ZFSet.pair_mem_prod.mpr ⟨hl _ _ hz _ _ rfl, hk⟩⟩, htf⟩)
  obtain ⟨q, hq, h₁, h₂, h₃⟩ := h' h
  exact ⟨q, hq, h₁, h₂, fun f c h y k he ↦ mem_trans_aleph1 hβ (h₃ f c h y k he) hβ'⟩

/-- **One step of the construction of a generic condition.** -/
theorem System.exists_step (S : System V E L) (hN : Model V θ N)
    (hE : Model.height V N ∈ E) (hp : p ∈ conds V (param (aleph1In V) E L)) (hpN : p ∈ N)
    (hDN : D ∈ N) (hDs : D ⊆ conds V (param (aleph1In V) E L))
    (hDd : (ladderPoset V (param (aleph1In V) E L)).IsDense D) (hΦN : Φ ∈ N)
    (hΦf : Set.Finite {f | f ∈ Φ}) (hΦ : ∀ f ∈ Φ, Colour (aleph1In V) f) :
    ∃ q ∈ D, q ∈ N ∧ p ⊆ q ∧ ∀ f ∈ Φ, ∀ n : ℕ, ∀ y k, tri (Model.height V N) (zfNat n) y ∈ L →
      tri (Model.height V N) (zfNat n) k ∈ f → ¬ Def p f y → Def q f y → cell f y k ∈ q := by
  set δ := Model.height V N with hδ
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have h1N := hN.aleph1 hpN
  have hωN := hN.omega_mem hpN
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hΦV := hN.trans hΦN
  have hDV := hN.trans hDN
  obtain ⟨hpV, hpg, -⟩ := S.mem_conds.mp hp
  have hδ1 : δ ∈ aleph1In V := hN.height_mem
  have hΦc : IsCountableIn V Φ := isCountableIn_of_isFiniteIn hΦV
    ((mem_b3FinSubsetsIn hΦV).mp ((mem_finSubsetsIn_iff hΦV).mpr ⟨fun _ h ↦ h, hΦf⟩)).2.2
  set A := ZFSet.prod Φ (ZFSet.prod (aleph1In V) ZFSet.omega) with hA
  have hAV : A ∈ V := prod_mem hΦV (prod_mem h1 hω)
  have hFN : b3FinSubsetsIn V A ∈ N := TreePoset.model_finSubsets_mem hN
    (TreePoset.model_prod_mem hN hΦN (TreePoset.model_prod_mem hN h1N hωN))
  -- a bound for the given condition
  obtain ⟨β₀, hβ₀N, hβ₀, hlow⟩ := hN.witness h1N (P := fun β ↦ Low β p) (pureDelta0_low 0 1) [p]
    (by simpa using hpN) (fun _ _ ↦ Iff.rfl) (by
      obtain ⟨β, hβ, h⟩ := S.exists_height hp
      exact ⟨β, hβ, fun f c hc y k he ↦ h f y k (by subst he; exact hc)⟩)
  -- an ordinal closed under the bounding function
  have hB : Definable2 V (Bounds (b3FinSubsetsIn V A) D p) :=
    ((pureDelta0_bounds 2 3 4 0 1).toDefinable2 (M := V) [b3FinSubsetsIn V A, D, p] (by
      simp [hN.trans hFN, hDV, hpV])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨b, hbN, hb1, hβb, hb⟩ := hN.witness h1N (P := fun b ↦ β₀ ∈ b ∧ ∀ γ ∈ b, ∃ β ∈ b,
      γ ∈ β ∧ ∃ β' ∈ β, Bounds (b3FinSubsetsIn V A) D p γ β')
    ((PureDelta0.mem 1 0).and (.ball 0 (.bex 1 ((PureDelta0.mem 1 0).and
      (.bex 0 (pureDelta0_bounds 5 6 7 2 0)))))) [β₀, b3FinSubsetsIn V A, D, p]
    (by simp [hβ₀N, hFN, hDN, hpN]) (fun _ _ ↦ Iff.rfl) (by
      obtain ⟨C, hC, hCc, hcl⟩ := exists_club_closed hB fun γ hγ ↦
        exists_bounds S hDV hDs hpV hΦV hΦc hγ
      obtain ⟨b, hb, hβb⟩ := hCc.2.1 β₀ hβ₀
      exact ⟨b, hCc.1 hb, hβb, (hcl b hb).2⟩)
  have hbδ : b ∈ δ := ZFSet.mem_inter.mpr ⟨hbN, hb1⟩
  have hbo := isOrdinal_aleph1In.mem hb1
  -- the points of the ladder below this ordinal
  let s := ZFSet.sep (fun y ↦ ∃ n : ℕ, tri δ (zfNat n) y ∈ L) b
  have hs : Set.Finite {y | y ∈ s} := by
    obtain ⟨m, hm⟩ := Filter.eventually_atTop.mp (S.tendsto δ hE b hbδ)
    have : {y | y ∈ s} ⊆ ⋃ n ∈ {n | n < m}, {y | tri δ (zfNat n) y ∈ L} := fun y hy ↦ by
      obtain ⟨hyb, n, hn⟩ := ZFSet.mem_sep.mp hy
      exact Set.mem_biUnion (lt_of_not_ge fun h ↦ ZFSet.mem_asymm (hm n h y hn) hyb :
        n ∈ {n | n < m}) hn
    exact ((Set.finite_lt_nat m).biUnion fun n _ ↦
      Set.Subsingleton.finite fun y hy y' hy' ↦ S.uniq δ hE n y y' hy hy').subset this
  obtain ⟨γ, hγ, hsγ⟩ := exists_bound_of_finite hs (ZFSet.sep_subset) hb1
    (by
      rcases lt_trichotomy_aleph1 zero_mem_aleph1 hb1 with h | h | h
      exacts [h, (ZFSet.notMem_empty _ (h ▸ hβb)).elim, (ZFSet.notMem_empty _ h).elim])
    fun γ hγ ↦ let ⟨β, hβ, h, _⟩ := hb γ hγ; ⟨β, hβ, h⟩
  -- the prescribed values
  let t := ZFSet.sep (fun z ↦ ∃ f y k, z = cell f y k ∧ y ∈ s ∧ ¬ Def p f y ∧
    ∃ n : ℕ, tri δ (zfNat n) y ∈ L ∧ tri δ (zfNat n) k ∈ f) A
  have ht {f y k : ZFSet.{u}} : cell f y k ∈ t ↔ f ∈ Φ ∧ y ∈ s ∧ k ∈ ZFSet.omega ∧ ¬ Def p f y ∧
      ∃ n : ℕ, tri δ (zfNat n) y ∈ L ∧ tri δ (zfNat n) k ∈ f := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hf, -, hk⟩, f', y', k', h, hr⟩
      obtain ⟨rfl, rfl, rfl⟩ := cell_inj.mp h
      exact ⟨hf, hr.1, hk, hr.2⟩
    · rintro ⟨hf, hy, hk, hr⟩
      exact ⟨⟨hf, mem_aleph1_trans (ZFSet.mem_sep.mp hy).1 hb1, hk⟩, f, y, k, rfl, hy, hr⟩
  have htA : t ⊆ A := ZFSet.sep_subset
  have huniq {f y k k' : ZFSet.{u}} (h : cell f y k ∈ t) (h' : cell f y k' ∈ t) : k = k' := by
    obtain ⟨hf, -, hk, -, n, hn, hfn⟩ := ht.mp h
    obtain ⟨-, -, hk', -, n', hn', hfn'⟩ := ht.mp h'
    obtain rfl := S.inj δ hE n n' y hn hn'
    exact (hΦ f hf).uniq δ hδ1 _ (zfNat_mem_omega n) k hk k' hk' hfn hfn'
  have hcells {z : ZFSet.{u}} (hz : z ∈ t) : ∃ f ∈ Φ, ∃ y ∈ s, ∃ k ∈ ZFSet.omega.{u},
      z = cell f y k := by
    obtain ⟨-, f, y, k, rfl, -⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨hf, hy, hk, -⟩ := ht.mp hz
    exact ⟨f, hf, y, hy, k, hk, rfl⟩
  have htf : Set.Finite {z | z ∈ t} := by
    have : {z | z ∈ t} ⊆ ⋃ f ∈ {f | f ∈ Φ}, ⋃ y ∈ {y | y ∈ s}, {z | z ∈ t ∧ ∃ k, z = cell f y k} :=
      fun z hz ↦ by
        obtain ⟨f, hf, y, hy, k, -, rfl⟩ := hcells hz
        exact Set.mem_biUnion (x := f) hf (Set.mem_biUnion (x := y) hy ⟨hz, k, rfl⟩)
    refine (hΦf.biUnion fun f _ ↦ hs.biUnion fun y _ ↦ Set.Subsingleton.finite ?_).subset this
    rintro _ ⟨h, k, rfl⟩ _ ⟨h', k', rfl⟩
    rw [huniq h h']
  have hδN {y : ZFSet.{u}} (hy : y ∈ δ) : y ∈ N := (ZFSet.mem_inter.mp hy).1
  have hbN' : b ⊆ δ := (isOrdinal_aleph1In.mem hδ1).isTransitive _ hbδ
  have htN : t ∈ N := hN.finite_mem hpN htf fun z hz ↦ by
    obtain ⟨f, hf, y, hy, k, hk, rfl⟩ := hcells hz
    exact hN.pair (hN.countable_subset hΦN hΦc hf) (hN.pair (hδN (hbN' (ZFSet.mem_sep.mp hy).1))
      (hN.countable_subset hωN isCountableIn_omega hk))
  have htF : t ∈ b3FinSubsetsIn V A := (mem_finSubsetsIn_iff hAV).mpr ⟨htA, htf⟩
  -- some member of the dense set contains the prescribed values
  have hex : ∃ q ∈ D, p ⊆ q ∧ t ⊆ q := by
    obtain ⟨Ψ, hΨ, hΨc, hΨf, hm⟩ := S.exists_colours hp
    have hββ : β₀ ⊆ b := hbo.isTransitive _ hβb
    obtain ⟨q, hq, hqg, hqc, hpq, htq, -⟩ := exists_extend S hpV hpg hb1
      (fun f y k h ↦ hββ (hlow _ _ h _ _ rfl)) (union_mem hΦV hΨ)
      (isCountableIn_union hΦV hΨ hΦc hΨc) (fun f hf ↦ (ZFSet.mem_union.mp hf).elim (hΦ f) (hΨf f))
      (fun f y k h ↦ ZFSet.mem_union.mpr (.inr ((hm f).mpr ⟨y, k, h⟩))) (hN.trans htN) htf
      (fun z hz ↦ by
        obtain ⟨f, hf, y, hy, k, hk, rfl⟩ := hcells hz
        exact ⟨f, ZFSet.mem_union.mpr (.inl hf), y, (ZFSet.mem_sep.mp hy).1, k, hk, rfl,
          (ht.mp hz).2.2.2.1⟩) fun f y k k' h h' ↦ huniq h h'
    obtain ⟨r, hr, hrq⟩ := hDd q (S.mem_conds.mpr ⟨hq, hqg, hqc⟩)
    have := (le_iff.mp hrq).2.2
    exact ⟨r, hr, fun _ h ↦ this (hpq h), fun _ h ↦ this (htq h)⟩
  obtain ⟨β, hβb', -, β', hβ', hbd⟩ := hb γ hγ
  have hβ'b : β' ∈ b := hbo.isTransitive _ hβb' hβ'
  obtain ⟨q, hqN, hqD, hpq, htq, hql⟩ := hN.witness hDN
    (P := fun q ↦ p ⊆ q ∧ t ⊆ q ∧ Low β' q) ((PureDelta0.subset 1 0).and
      ((PureDelta0.subset 2 0).and (pureDelta0_low 3 0))) [p, t, β']
    (by simp [hpN, htN, hδN (hbN' hβ'b)]) (fun _ _ ↦ Iff.rfl)
    (hbd t htF (fun f c h y k he ↦ by
      subst he
      exact hsγ (ht.mp h).2.1) hex)
  refine ⟨q, hqD, hqN, hpq, fun f hf n y k hy hk hn ⟨k', _, hk'⟩ ↦ htq (ht.mpr ⟨hf,
    ZFSet.mem_sep.mpr ⟨hbo.isTransitive _ hβ'b (hql _ _ hk' _ _ rfl), n, hy⟩, ?_, hn, n, hy, hk⟩)⟩
  obtain ⟨d', -, n', -, k', hk', he⟩ := (hΦ f hf).sub _ hk
  exact (tri_inj.mp he).2.2 ▸ hk'

end TopologyByExample.Forcing.LadderPoset
