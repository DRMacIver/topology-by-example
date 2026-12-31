/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import all TopologyByExample.OpenProblems.Resolved.RemainderCondensation
import TopologyByExample.OpenProblems.Resolved.AlmostExtensions
import TopologyByExample.Theorems.CpInterpolation

/-!
# Dense subspaces of the double pointwise function space of ℕ*

Under CH every dense subspace of this space fails countable tightness. Fix an
element F of the subspace. Along ω₁ approximate F on every finite list of tests.
At each step extend a partial set of integers so that all its total extensions
give clopen indicators on which the current approximant stays below F by at
least one. A single total set then witnesses this gap for any countably many
of the approximants.

This uses the partial sets and trace lemmas from Deklan Webster's
proof of TBE-OP-1452.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.DoubleRemainder

open TkachukCpOpenProblems AlmostExtensions RemainderCondensation

private abbrev E := CpSpace BetaNatRemainder
private abbrev H := CpSpace E

private instance : T35Space E :=
  inferInstanceAs (T35Space {f : BetaNatRemainder → ℝ // Continuous f})

private def bit (b : Bool) : ℝ := if b then 1 else 0

private noncomputable def test (A : Set ℕ) : E :=
  ⟨fun u ↦ bit (trace A u), (continuous_of_discreteTopology (f := bit)).comp (continuous_trace A)⟩

private theorem test_excluding (x : E) (p : Partial) :
    ∃ q, p ≤ q ∧ ∀ A, q.Extends A → test A ≠ x := by
  have ht : @Continuous _ _ (.induced trace inferInstance) _ test := by
    let _ : TopologicalSpace (Set ℕ) := .induced trace inferInstance
    have h : Continuous trace := continuous_induced_dom
    exact Continuous.subtype_mk (continuous_pi fun u ↦
      (continuous_of_discreteTopology (f := bit)).comp ((continuous_apply u).comp h)) _
  have hi : Function.Injective bit := by
    intro a b
    cases a <;> cases b <;> simp [bit]
  obtain ⟨q, hx, hq⟩ := exists_excluding ht (fun A B hab ↦ funext fun u ↦
    hi (congrFun (Subtype.ext_iff.mp hab) u)) x p
  exact ⟨q, hq, fun A ha he ↦ hx (subset_closure ⟨A, ha, he⟩)⟩

private theorem exclude_list (s : Finset E) (p : Partial) :
    ∃ q, p ≤ q ∧ ∀ A, q.Extends A → test A ∉ s := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨p, le_rfl, fun _ _ ↦ Finset.notMem_empty _⟩
  | @insert x s _ ih =>
    obtain ⟨q, hpq, hs⟩ := ih
    obtain ⟨r, hqr, hx⟩ := test_excluding x q
    exact ⟨r, hpq.trans hqr, fun A ha hn ↦ (Finset.mem_insert.mp hn).elim
      (hx A ha) (hs A (Partial.Extends.of_le hqr ha))⟩

private theorem lock {p : Partial} {U : Set E} (ho : IsOpen U) (hp : test p.val ∈ U) :
    ∃ q, p ≤ q ∧ ∀ A, q.Extends A → test A ∈ U := by
  have hi : IsInducing (Subtype.val : E → BetaNatRemainder → ℝ) := ⟨rfl⟩
  obtain ⟨W, hw, rfl⟩ := hi.isOpen_iff.mp ho
  obtain ⟨s, V, hv, hs⟩ := isOpen_pi_iff.mp hw (test p.val).val hp
  obtain ⟨X, hx, hi, hX⟩ := exists_avoiding p.infinite_compl s.countable_toSet
  let q : Partial := ⟨Xᶜ, p.val, by rwa [compl_compl]⟩
  refine ⟨q, ⟨?_, by simp [q, Partial.Extends]⟩, fun A ha ↦ hs fun u hu ↦ ?_⟩
  · exact (finite_empty (α := ℕ)).subset fun n hn ↦ hn.2 (fun h ↦ hx h hn.1)
  have he : (test A).val u = (test p.val).val u := congrArg bit
    (trace_eq ha (Ultrafilter.compl_mem_iff_notMem.mpr (hX u hu)))
  exact he.symm ▸ (hv u hu).2

private theorem evaluate (x : E) : Continuous (fun G : H ↦ G.val x) :=
  (continuous_apply x).comp continuous_subtypeVal

private def close (F : H) (s : Finset E) (ε : ℝ) : Set H :=
  {G | ∀ x ∈ s, dist (G.val x) (F.val x) < ε}

private theorem approximate {D : Set H} (hd : Dense D) (F : H) (s : Finset E)
    {ε : ℝ} (he : 0 < ε) {t : E} (ht : t ∉ s) :
    ∃ G ∈ D, G ∈ close F s ε ∧ G.val t < F.val t - 1 := by
  classical
  have ho : IsOpen (close F s ε) := by
    rw [show close F s ε = ⋂ x ∈ s, {G : H | dist (G.val x) (F.val x) < ε} by
      ext; simp [close]]
    exact isOpen_biInter_finset fun x _ ↦
      isOpen_lt ((evaluate x).dist continuous_const) continuous_const
  let u (x : E) := if x = t then F.val t - 2 else F.val x
  obtain ⟨g, hg⟩ := PointwiseFunctionSpace.exists_interpolant (insert t s).finite_toSet u
  let L : H := ⟨g.toFun, g.toContinuousMap.continuous⟩
  have hL : L ∈ close F s ε := by
    intro x hx
    change dist (g.toFun x) (F.val x) < ε
    rw [hg x (Finset.mem_insert_of_mem hx), show u x = F.val x from
      ite_eq_right (fun h : x = t ↦ ht (h ▸ hx)), dist_self]
    exact he
  have hLt : L.val t < F.val t - 1 := by
    change g.toFun t < _
    rw [hg t (Finset.mem_insert_self _ _), show u t = F.val t - 2 from ite_eq_left rfl]
    linarith
  obtain ⟨G, hG, hD⟩ := dense_iff_inter_open.mp hd _
    (ho.inter (isOpen_lt (evaluate t) (continuous_const (y := F.val t - 1)))) ⟨L, hL, hLt⟩
  exact ⟨G, hD, hG⟩

private abbrev Request := Finset E × ℕ

private theorem enumerate (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ e : OmegaOne → Request, Function.Surjective e := by
  classical
  have hl : #(Finset E) ≤ 𝔠 := (mk_le_of_surjective List.toFinset_surjective).trans
    ((mk_list_le_max _).trans (max_le aleph0_le_continuum mk_cpSpace_le))
  have hr : #Request ≤ #OmegaOne := by
    rw [show #OmegaOne = ℵ₁ from (mk_toType _).trans (Ordinal.card_omega 1), ← ch]
    simp only [Request, mk_prod, lift_id, mk_nat]
    exact mul_le_of_le aleph0_le_continuum hl aleph0_le_continuum
  obtain ⟨i⟩ := hr
  exact ⟨Function.invFun i, Function.invFun_surjective i.injective⟩

private noncomputable def meets (F : H) (b : Request) : Set H := close F b.1 (1 / (b.2 + 1))

private theorem near {D : Set H} {F : D} {U : Set D} (ho : IsOpen U) (hf : F ∈ U) :
    ∃ b, ∀ G : D, G.val ∈ meets F.val b → G ∈ U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  have hi : IsInducing (Subtype.val : H → E → ℝ) := ⟨rfl⟩
  obtain ⟨W, hw, rfl⟩ := hi.isOpen_iff.mp hv
  obtain ⟨s, Z, hz, hs⟩ := isOpen_pi_iff.mp hw F.val.val hf
  have h : ∀ᶠ n : ℕ in atTop, ∀ x ∈ s, Metric.ball (F.val.val x) (1 / ((n : ℝ) + 1)) ⊆ Z x := by
    refine (Finset.eventually_all _).mpr fun x hx ↦ ?_
    obtain ⟨δ, hd, hd'⟩ := Metric.mem_nhds_iff.mp ((hz x hx).1.mem_nhds (hz x hx).2)
    filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds hd)]
      with n hn using (Metric.ball_subset_ball hn.le).trans hd'
  obtain ⟨n, hn⟩ := h.exists
  exact ⟨(s, n), fun G hG ↦ hs fun x hx ↦ hn x hx (hG x hx)⟩

private def good (D : Set H) (F : H) (b : Request) : Set Partial :=
  {p | ∃ G : D, G.val ∈ meets F b ∧
    ∀ A, p.Extends A → G.val.val (test A) < F.val (test A) - 1}

private theorem step {D : Set H} (hd : Dense D) (F : H) (b : Request) (p : Partial) :
    ∃ q ∈ good D F b, p ≤ q := by
  obtain ⟨r, hr, hs⟩ := exclude_list b.1 p
  obtain ⟨G, hg, hm, hl⟩ := approximate hd F b.1
    (by positivity : (0 : ℝ) < 1 / (b.2 + 1)) (hs r.val (by simp [Partial.Extends]))
  obtain ⟨q, hq, hu⟩ := lock (p := r)
    (isOpen_lt G.property (F.property.sub (continuous_const (y := 1)))) hl
  exact ⟨q, ⟨⟨G, hg⟩, hm, hu⟩, hr.trans hq⟩

/-- TBE-OP-2753 has a negative answer under CH. -/
public theorem op2753 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ CpCpBetaNatRemainderHasDenseCountablyTightSubspace := by
  classical
  rintro ⟨D, hd, hct⟩
  have : Nonempty H := ⟨⟨fun _ ↦ 0, continuous_const⟩⟩
  obtain ⟨F, hF⟩ := hd.nonempty
  obtain ⟨e, he⟩ := enumerate ch
  obtain ⟨p, hm, hp⟩ := exists_monotone Partial.exists_bound
    (fun ξ ↦ good D F (e ξ)) fun ξ ↦ step hd F (e ξ)
  choose G hG hgap using hp
  let z : D := ⟨F, hF⟩
  have hz : z ∈ closure (range G) := by
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨b, hb⟩ := near ho hu
    obtain ⟨ξ, rfl⟩ := he b
    exact ⟨G ξ, hb _ (hG ξ), mem_range_self _⟩
  obtain ⟨B, hb, hc, hz'⟩ := hct.out _ z hz
  choose i hi using fun x : B ↦ hb x.property
  have := hc.to_subtype
  obtain ⟨ξ, hξ⟩ := OmegaOne.bddAbove_of_countable (countable_range i)
  let t := test (p ξ).val
  have hclosed : IsClosed {x : D | x.val.val t ≤ F.val t - 1} :=
    isClosed_le ((evaluate t).comp continuous_subtypeVal) continuous_const
  have hsub : B ⊆ {x : D | x.val.val t ≤ F.val t - 1} := by
    intro x hx
    obtain ⟨η, heq, hη⟩ : ∃ η, G η = x ∧ η ≤ ξ :=
      ⟨i ⟨x, hx⟩, hi _, hξ (mem_range_self _)⟩
    rw [← heq]
    exact (hgap η (p ξ).val (hm hη).2).le
  have bad : F.val t ≤ F.val t - 1 := closure_minimal hsub hclosed hz'
  linarith

end TopologyByExample.OpenProblems.Resolved.DoubleRemainder
