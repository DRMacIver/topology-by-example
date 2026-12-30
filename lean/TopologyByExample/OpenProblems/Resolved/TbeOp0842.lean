/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.ProperForcingAxiom
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.ClosedSeparablePFA
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer067
import TopologyByExample.OpenProblems.Resolved.NormalDense
import TopologyByExample.OpenProblems.Resolved.SpreadPowers
import TopologyByExample.Theorems.CpExtraDensity
import TopologyByExample.Theorems.SpreadLindelofPFA

/-!
# Squares of perfectly normal function spaces under the Proper Forcing Axiom

Under the Proper Forcing Axiom, if `C_p(X)` is perfectly normal, then so is `C_p(X) × C_p(X)`.

The first ingredient holds in ZFC and is a theorem of Reznichenko: if `C_p(X)` is normal, then its
closed discrete subsets are countable. The argument given here squeezes the values of the functions
into `(-1, 1)`. If `D` is an uncountable closed discrete set, then after shrinking `D` there are a
`δ > 0` and finite sets `F_d` such that any two distinct `d, e` in `D` differ by at least `δ` at
some point of `F_d`. The convex combinations `(1 - λ) d + λ e` of the squeezed functions, with
`d ≠ e` in `D` and `λ = δ / 8`, then have no accumulation point in `D`. Normality and the countable
chain condition separate `D` from the closure of these combinations by countably many basic boxes.
Some box contains uncountably many members of `D`, and hence one of them, `d`, which is a limit on
the finitely many coordinates of the box of other members `e`. The combinations of `d` and `e` then
enter the box, a contradiction.

In a perfectly normal space it follows that all discrete sets are countable, so `C_p(X)` has
countable spread. Under the Proper Forcing Axiom the square then has countable spread as well, and
by Todorčević's theorem it is hereditarily Lindelöf, hence perfectly normal.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0842

open TopologyByExample TopologyByExample.SetTheory TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.TkachukCpOpenProblems
open TopologyByExample.OpenProblems.Resolved

variable {X : Type} [TopologicalSpace X]

/-- The homeomorphism of the line onto `(-1, 1)`. -/
private noncomputable def sq (t : ℝ) : ℝ := t / (1 + |t|)

/-- The inverse of `sq`. -/
private noncomputable def usq (s : ℝ) : ℝ := s / (1 - |s|)

private theorem abs_sq_lt (t : ℝ) : |sq t| < 1 := by
  have h : 0 < 1 + |t| := by positivity
  rw [sq, abs_div, abs_of_pos h, div_lt_one h]
  linarith

private theorem usq_sq (t : ℝ) : usq (sq t) = t := by
  have h : 0 < 1 + |t| := by positivity
  have h1 : |sq t| = |t| / (1 + |t|) := by rw [sq, abs_div, abs_of_pos h]
  have h2 : 1 - |sq t| = (1 + |t|)⁻¹ := by
    rw [h1]
    field
  rw [usq, h2, sq]
  field

private theorem sq_usq {s : ℝ} (hs : |s| < 1) : sq (usq s) = s := by
  have h : 0 < 1 - |s| := by linarith
  have h1 : |usq s| = |s| / (1 - |s|) := by rw [usq, abs_div, abs_of_pos h]
  have h2 : 1 + |usq s| = (1 - |s|)⁻¹ := by
    rw [h1]
    field
  rw [sq, h2, usq]
  field

private theorem continuous_sq : Continuous sq :=
  continuous_id.div (continuous_const.add continuous_abs) fun t ↦ by positivity

private theorem continuousAt_usq {s : ℝ} (hs : |s| < 1) : ContinuousAt usq s :=
  continuousAt_id.div (continuousAt_const.sub continuous_abs.continuousAt) (by
    change (1 : ℝ) - |s| ≠ 0
    linarith)

/-- The convex combination of two values, taken in `(-1, 1)`. -/
private noncomputable def mix (l s t : ℝ) : ℝ := (1 - l) * sq s + l * sq t

private theorem abs_mix_lt {l : ℝ} (hl : 0 < l) (hl1 : l < 1) (s t : ℝ) : |mix l s t| < 1 := by
  have h1 := abs_lt.1 (abs_sq_lt s)
  have h2 := abs_lt.1 (abs_sq_lt t)
  have h3 : 0 < 1 - l := by linarith
  rw [abs_lt, mix]
  constructor
  · nlinarith [mul_pos h3 (show 0 < sq s + 1 by linarith), mul_pos hl
      (show 0 < sq t + 1 by linarith)]
  · nlinarith [mul_pos h3 (show 0 < 1 - sq s by linarith), mul_pos hl
      (show 0 < 1 - sq t by linarith)]

private theorem continuous_eval (x : X) : Continuous fun f : CpSpace X ↦ f.val x :=
  (continuous_apply x).comp continuous_subtypeVal

/-- Basic neighbourhoods in `C_p(X)` measured after squeezing. -/
private theorem exists_sq_nhd {U : Set (CpSpace X)} (hU : IsOpen U) {d : CpSpace X} (hd : d ∈ U) :
    ∃ (F : Finset X) (n : ℕ), ∀ f : CpSpace X,
      (∀ x ∈ F, |sq (f.val x) - sq (d.val x)| < 1 / (n + 1)) → f ∈ U := by
  obtain ⟨R, hR, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨F, u, hu, hF⟩ := isOpen_pi_iff.1 hR _ hd
  have h (x : F) : ∃ r > 0, ∀ s, |s - sq (d.val x)| < r → usq s ∈ u x := by
    have hc : usq ⁻¹' u x ∈ 𝓝 (sq (d.val x)) := by
      refine (continuousAt_usq (abs_sq_lt _)).preimage_mem_nhds ?_
      rw [usq_sq]
      exact (hu x x.property).1.mem_nhds (hu x x.property).2
    obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.1 hc
    exact ⟨r, hr, fun s hs ↦ hb (by rwa [Metric.mem_ball, Real.dist_eq])⟩
  choose r hr hru using h
  have hn : ∃ n : ℕ, ∀ x : F, 1 / ((n : ℝ) + 1) ≤ r x := by
    have h1 (x : F) : ∀ᶠ n : ℕ in Filter.atTop, 1 / ((n : ℝ) + 1) < r x :=
      tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const (hr x)
    obtain ⟨n, hn⟩ := (Filter.eventually_all.2 h1).exists
    exact ⟨n, fun x ↦ (hn x).le⟩
  obtain ⟨n, hn⟩ := hn
  refine ⟨F, n, fun f hf ↦ hF fun x hx ↦ ?_⟩
  have := hru ⟨x, hx⟩ _ ((hf x hx).trans_le (hn ⟨x, hx⟩))
  rwa [usq_sq] at this

/-- An uncountable family of points of a finite power of the line has a member which is a limit of
other members. -/
private theorem exists_limit {ι H : Type} [Finite H] {S : Set ι} (hS : ¬ S.Countable)
    (r : ι → H → ℝ) :
    ∃ d ∈ S, ∀ W : Set (H → ℝ), IsOpen W → r d ∈ W → ∃ e ∈ S, e ≠ d ∧ r e ∈ W := by
  by_contra! h
  have h1 (d : S) : ∃ W ∈ countableBasis (H → ℝ), r d ∈ W ∧ ∀ e ∈ S, e ≠ d → r e ∉ W := by
    obtain ⟨W, hW, hd, he⟩ := h d d.property
    obtain ⟨V, hV, hdV, hVW⟩ := (isBasis_countableBasis (H → ℝ)).exists_subset_of_mem_open hd hW
    exact ⟨V, hV, hdV, fun e hes hne heV ↦ he e hes hne (hVW heV)⟩
  choose W hW hd he using h1
  have : Countable (countableBasis (H → ℝ)) := (countable_countableBasis _).to_subtype
  have hi : Function.Injective fun d : S ↦ (⟨W d, hW d⟩ : countableBasis (H → ℝ)) := by
    intro a b hab
    have hab' : W a = W b := congrArg Subtype.val hab
    by_contra hne
    exact he a b b.property (fun h ↦ hne (Subtype.ext h).symm) (hab' ▸ hd b)
  exact hS (countable_coe_iff.1 hi.countable)

/-- Reznichenko's theorem: closed discrete subsets of a normal `C_p(X)` are countable. -/
private theorem countable_of_closed_discrete [T35Space X] [NormalSpace (CpSpace X)] {D : Set
  (CpSpace X)}
    (hc : IsClosed D) (hd : IsDiscrete D) : D.Countable := by
  classical
  have h1 (d : CpSpace X) : ∃ (F : Finset X) (n : ℕ), d ∈ D → ∀ e ∈ D,
      (∀ x ∈ F, |sq (e.val x) - sq (d.val x)| < 1 / (n + 1)) → e = d := by
    by_cases hdD : d ∈ D
    · obtain ⟨U, hU, hUD⟩ := isDiscrete_iff_forall_mem_exists_isOpen.1 hd d hdD
      obtain ⟨F, n, hF⟩ := exists_sq_nhd hU (hUD.ge rfl).1
      exact ⟨F, n, fun _ e he h ↦ hUD.le ⟨hF e h, he⟩⟩
    · exact ⟨∅, 0, fun h ↦ (hdD h).elim⟩
  choose F N hF using h1
  by_contra hn
  obtain ⟨n, hn'⟩ : ∃ n, ¬ {d ∈ D | N d = n}.Countable := by
    by_contra! h
    refine hn ((countable_iUnion h).mono fun d hdD ↦ ?_)
    exact mem_iUnion.2 ⟨N d, show d ∈ {d' ∈ D | N d' = N d} from ⟨hdD, rfl⟩⟩
  set E := {d ∈ D | N d = n}
  have hED : E ⊆ D := fun _ h ↦ h.1
  set δ : ℝ := 1 / (n + 1) with hδ
  have hδ0 : 0 < δ := by positivity
  have hδ1 : δ ≤ 1 := by
    rw [hδ, div_le_one (by positivity)]
    have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    linarith
  set l : ℝ := δ / 8 with hl
  have hl0 : 0 < l := by positivity
  have hl1 : l < 1 := by linarith
  have far (d) (hdE : d ∈ E) (e) (heE : e ∈ E) (hne : e ≠ d) :
      ∃ x ∈ F d, δ ≤ |sq (e.val x) - sq (d.val x)| := by
    by_contra! h
    exact hne (hF d (hED hdE) e (hED heE) (hdE.2.symm ▸ h))
  have hE : IsClosed E := isClosed_of_subset_discrete_closed hED hd hc
  set G : Set (CpSpace X) :=
    {b | ∃ d ∈ E, ∃ e ∈ E, d ≠ e ∧ ∀ x, sq (b.val x) = mix l (d.val x) (e.val x)}
  have hdis : Disjoint E (closure G) := by
    rw [Set.disjoint_left]
    intro k hk hcl
    set W : Set (CpSpace X) := ⋂ x ∈ F k, {f | |sq (f.val x) - sq (k.val x)| < l * δ / 2}
    have hW : IsOpen W := isOpen_biInter_finset fun x _ ↦
      isOpen_lt (((continuous_sq.comp (continuous_eval x)).sub continuous_const).abs)
        continuous_const
    have hkW : k ∈ W := mem_iInter₂.2 fun x _ ↦ by
      change |sq (k.val x) - sq (k.val x)| < l * δ / 2
      rw [sub_self, abs_zero]
      positivity
    obtain ⟨b, hbW, d, hdE, e, heE, hne, hb⟩ := mem_closure_iff.1 hcl W hW hkW
    have hlδ : l * δ ≤ l := mul_le_of_le_one_right hl0.le hδ1
    have near (x) (hx : x ∈ F k) : |mix l (d.val x) (e.val x) - sq (k.val x)| < l * δ / 2 := by
      rw [← hb x]
      exact mem_iInter₂.1 hbW x hx
    by_cases hdk : d = k
    · obtain ⟨x, hx, hfar⟩ := far k hk e heE fun h ↦ hne (hdk.trans h.symm)
      have h2 := near x hx
      have h3 : mix l (d.val x) (e.val x) - sq (k.val x)
          = l * (sq (e.val x) - sq (k.val x)) := by
        rw [mix, hdk]
        ring
      rw [h3, abs_mul, abs_of_pos hl0] at h2
      have h4 := mul_le_mul_of_nonneg_left hfar hl0.le
      have h5 : 0 < l * δ := mul_pos hl0 hδ0
      linarith
    · obtain ⟨x, hx, hfar⟩ := far k hk d hdE hdk
      have h2 := near x hx
      have h3 : sq (d.val x) - sq (k.val x) = mix l (d.val x) (e.val x) - sq (k.val x)
          - l * (sq (e.val x) - sq (d.val x)) := by
        rw [mix]
        ring
      have h4 : |sq (e.val x) - sq (d.val x)| ≤ 2 := by
        have h6 := abs_lt.1 (abs_sq_lt (e.val x))
        have h7 := abs_lt.1 (abs_sq_lt (d.val x))
        rw [abs_le]
        constructor <;> linarith
      have h5 : |l * (sq (e.val x) - sq (d.val x))| ≤ l * 2 := by
        rw [abs_mul, abs_of_pos hl0]
        exact mul_le_mul_of_nonneg_left h4 hl0.le
      rw [h3] at hfar
      have := hfar.trans (abs_sub _ _)
      linarith
  have dense : IsDenseInducing (Subtype.val : CpSpace X → X → ℝ) := by
    refine ⟨⟨rfl⟩, ?_⟩
    refine (PointwiseFunctionSpace.denseRange_toFun (X := X) (Y := ℝ)).mono ?_
    rintro _ ⟨g, rfl⟩
    exact ⟨⟨g.toFun, g.toContinuousMap.continuous⟩, rfl⟩
  obtain ⟨J, _, T, V, hV, hA, hB⟩ :=
    NormalDense.exists_boxes (L := CpSpace X) dense hE isClosed_closure hdis
  obtain ⟨j, hj⟩ : ∃ j, ¬ {d ∈ E | ∀ x ∈ T j, d.val x ∈ V j x}.Countable := by
    by_contra! h
    refine hn' ((countable_iUnion h).mono fun d hdE ↦ ?_)
    obtain ⟨j, hj⟩ := hA d hdE
    exact mem_iUnion.2 ⟨j, hdE, hj⟩
  obtain ⟨d, ⟨hdE, hdj⟩, hlim⟩ := exists_limit hj fun (d : CpSpace X) (x : T j) ↦ d.val x.val
  let g (v : T j → ℝ) (x : T j) : ℝ := usq (mix l (d.val x.val) (v x))
  have hg : Continuous g := continuous_pi fun x ↦ by
    refine continuous_iff_continuousAt.2 fun v ↦ ?_
    refine ContinuousAt.comp (g := usq) (continuousAt_usq (abs_mix_lt hl0 hl1 _ _)) ?_
    exact (continuous_const.add
      (continuous_const.mul (continuous_sq.comp (continuous_apply x)))).continuousAt
  let B : Set (T j → ℝ) := Set.pi univ fun x ↦ V j x.val
  have hBo : IsOpen B := isOpen_set_pi finite_univ fun x _ ↦ hV j x.val
  have hdB : (fun x : T j ↦ d.val x.val) ∈ g ⁻¹' B := fun x _ ↦ by
    have h2 : g (fun x : T j ↦ d.val x.val) x = d.val x.val := by
      have h3 : mix l (d.val x.val) (d.val x.val) = sq (d.val x.val) := by
        rw [mix]
        ring
      change usq (mix l (d.val x.val) (d.val x.val)) = d.val x.val
      rw [h3, usq_sq]
    rw [h2]
    exact hdj x.val x.property
  obtain ⟨e, ⟨heE, -⟩, hne, heB⟩ := hlim _ (hBo.preimage hg) hdB
  have hbc : Continuous fun x ↦ usq (mix l (d.val x) (e.val x)) := by
    refine continuous_iff_continuousAt.2 fun x ↦ ?_
    refine ContinuousAt.comp (g := usq) (continuousAt_usq (abs_mix_lt hl0 hl1 _ _)) ?_
    exact ((continuous_const.mul (continuous_sq.comp d.property)).add
      (continuous_const.mul (continuous_sq.comp e.property))).continuousAt
  let b : CpSpace X := ⟨_, hbc⟩
  have hbG : b ∈ G :=
    ⟨d, hdE, e, heE, hne.symm, fun x ↦ sq_usq (abs_mix_lt hl0 hl1 _ _)⟩
  exact hB b (subset_closure hbG) j fun x hx ↦ heB ⟨x, hx⟩ (mem_univ _)

/-- A perfectly normal `C_p(X)` has countable spread. -/
private theorem countable_of_isDiscrete [T35Space X] [PerfectlyNormalSpace (CpSpace X)] {D : Set
  (CpSpace X)}
    (hD : IsDiscrete D) : D.Countable := by
  have : T1Space (CpSpace X) := inferInstanceAs (T1Space {f : X → ℝ // Continuous f})
  choose! V hV hVD using isDiscrete_iff_forall_mem_exists_isOpen.1 hD
  have hG : IsOpen (⋃ d ∈ D, V d) := isOpen_biUnion fun d hd ↦ hV d hd
  obtain ⟨T, hT, hTc, he⟩ := PerfectlyNormalSpace.closed_gdelta hG.isClosed_compl
  have hpiece (t) (ht : t ∈ T) : (D ∩ tᶜ).Countable := by
    have hcl (A : Set (CpSpace X)) (hA : A ⊆ D ∩ tᶜ) : IsClosed A := by
      refine isClosed_of_closure_subset fun x hx ↦ ?_
      have hxt : x ∈ tᶜ := closure_minimal (hA.trans inter_subset_right)
        (hT t ht).isClosed_compl hx
      have hxG : x ∈ ⋃ d ∈ D, V d := by
        by_contra h
        have : x ∈ ⋂₀ T := by
          rw [← he]
          exact h
        exact hxt (this t ht)
      obtain ⟨d, hd, hxd⟩ := mem_iUnion₂.1 hxG
      have h1 : V d ∩ A ⊆ {d} := fun y hy ↦ (hVD d hd).le ⟨hy.1, (hA hy.2).1⟩
      have h2 : x ∈ closure (V d ∩ A) := (hV d hd).inter_closure ⟨hxd, hx⟩
      have h3 : x = d := by simpa using closure_mono h1 h2
      subst h3
      obtain ⟨y, hy⟩ := closure_nonempty_iff.1 ⟨x, h2⟩
      exact mem_singleton_iff.1 (h1 hy) ▸ hy.2
    refine countable_of_closed_discrete (hcl _ Subset.rfl) ?_
    rw [isDiscrete_iff_forall_mem_exists_isClosed]
    exact fun S hS ↦ ⟨S, hcl S hS, inter_eq_left.2 hS⟩
  refine (hTc.biUnion hpiece).mono fun d hd ↦ ?_
  have h1 : d ∉ ⋂₀ T := by
    rw [← he]
    exact fun h ↦ h (mem_iUnion₂.2 ⟨d, hd, ((hVD d hd).ge rfl).1⟩)
  simp only [mem_sInter, not_forall] at h1
  obtain ⟨t, ht, hdt⟩ := h1
  exact mem_iUnion₂.2 ⟨t, ht, hd, hdt⟩

/-- **TBE-OP-0842**, positive answer under the Proper Forcing Axiom: if `C_p(X)` is perfectly
normal, then so is its square. -/
theorem proved (hPFA : PFA) : CpPerfectlyNormalSquarePerfectlyNormal := fun X _ hX _ ↦ by
  have : RegularSpace (CpSpace X) :=
    inferInstanceAs (RegularSpace {f : X → ℝ // Continuous f})
  suffices HereditarilyLindelofSpace (CpSpace X × CpSpace X) from SpreadPowers.perfectlyNormalSpace
  rcases isEmpty_or_nonempty X with h | h
  · have : Subsingleton (CpSpace X) :=
      ⟨fun f g ↦ Subtype.ext (funext fun x ↦ (h.false x).elim)⟩
    exact ⟨fun S _ ↦ S.toFinite.countable.isLindelof⟩
  have hs : topSpread (CpSpace X) ≤ ℵ₀ := by
    refine csSup_le' ?_
    rintro _ ⟨D, hD, rfl⟩
    exact mk_le_aleph0_iff.2 (countable_coe_iff.2 (countable_of_isDiscrete hD))
  have h2 := ClosedSeparablePFA.op11243 hPFA X hX h hs
  have : CountableSpread (CpSpace X × CpSpace X) :=
    ⟨fun _ hD ↦ Solutions.TbeOp0179.countable_of_isDiscrete h2 hD⟩
  exact NoS.pfa_regular hPFA

end TopologyByExample.OpenProblems.Resolved.TbeOp0842
