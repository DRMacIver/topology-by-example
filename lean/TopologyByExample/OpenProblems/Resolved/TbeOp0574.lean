/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Data.Set.Finite.List

/-!
# A Rosenthal compactum whose non-`Gδ` points are not meagre

Let `C` be the Cantor set and `(V n)` an enumeration of its cylinders. For `a : C` let `f a` be the
function on `C × C` whose value at `(b, z)` with `b ≠ a` is the indicator of `z ∈ V n`, where `n`
is the first coordinate at which `a` and `b` differ, and which vanishes on `{a} × C`. The functions
`f a`, together with the functions obtained from `f a` by changing one value on `{a} × C` to one,
form a compactum of Baire class one functions, and the parameter `a` depends continuously on the
function. Every nonempty open set contains a whole fiber of the parameter map over each point of a
nonempty open subset of `C`, so by the Baire theorem every dense `Gδ` set contains a whole fiber.
No `f a` is a `Gδ` point.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Function Topology TopologicalSpace PiNat
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.RecentProgress3Part1

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0574

private abbrev C : Type := ℕ → Bool

private instance : PolishSpace C := {}

private noncomputable def s : ℕ ≃ List Bool :=
  (@Denumerable.eqv (List Bool) (Denumerable.ofEncodableOfInfinite _)).symm

private def V (n : ℕ) : Set C := {z | ∀ i < (s n).length, z i = (s n).getD i false}

private theorem eventually_le_length (L : ℕ) : ∀ᶠ n in atTop, L ≤ (s n).length := by
  have h : {n | (s n).length < L}.Finite :=
    (List.finite_length_lt Bool L).preimage s.injective.injOn
  rw [← Nat.cofinite_eq_atTop]
  filter_upwards [h.compl_mem_cofinite] with n hn
  exact not_lt.1 hn

private theorem eventually_separates {z w : C} (h : z ≠ w) :
    ∃ N, ∀ n ≥ N, z ∈ V n → w ∉ V n := by
  obtain ⟨i, hi⟩ := Function.ne_iff.1 h
  obtain ⟨N, hN⟩ := eventually_atTop.1 (eventually_le_length (i + 1))
  exact ⟨N, fun n hn hz hw ↦ hi ((hz i (hN n hn)).trans (hw i (hN n hn)).symm)⟩

private theorem firstDiff_eq {x y : C} {n : ℕ} (h : ∀ i < n, x i = y i) (hn : x n ≠ y n) :
    firstDiff x y = n := by
  have hne : x ≠ y := fun e ↦ hn (congrFun e n)
  rcases lt_trichotomy (firstDiff x y) n with hl | he | hl
  · exact absurd (h _ hl) (apply_firstDiff_ne hne)
  · exact he
  · exact absurd (apply_eq_of_lt_firstDiff hl) hn

private theorem firstDiff_stable {a b x : C} {n : ℕ} (hab : a ≠ b) (hn : firstDiff a b < n)
    (hx : ∀ i < n, x i = a i) : x ≠ b ∧ firstDiff x b = firstDiff a b := by
  have h1 : x (firstDiff a b) ≠ b (firstDiff a b) := by
    rw [hx _ hn]
    exact apply_firstDiff_ne hab
  refine ⟨fun e ↦ h1 (congrFun e _), firstDiff_eq (fun i hi ↦ ?_) h1⟩
  rw [hx _ (hi.trans hn)]
  exact apply_eq_of_lt_firstDiff hi

private theorem exists_mem_V (y : C) (F : Finset C) (hy : y ∉ F) (N : ℕ) :
    ∃ n > N, y ∈ V n ∧ ∀ w ∈ F, w ∉ V n := by
  let p : ℕ → List Bool := fun m ↦ List.ofFn fun i : Fin m ↦ y i
  have hinj : Injective fun m ↦ s.symm (p m) := by
    intro m k h
    have := congrArg List.length (s.symm.injective h)
    simpa [p] using this
  obtain ⟨m, hm1, hm2⟩ := ((hinj.nat_tendsto_atTop.eventually_gt_atTop N).and
    (eventually_ge_atTop (F.sup fun w ↦ firstDiff y w + 1))).exists
  have hs : s (s.symm (p m)) = p m := s.apply_symm_apply _
  have hget : ∀ i < m, (p m).getD i false = y i := by
    intro i hi
    simp [p, hi]
  have hlen : (p m).length = m := by simp [p]
  refine ⟨s.symm (p m), hm1, fun i hi ↦ ?_, fun w hw hwV ↦ ?_⟩
  · rw [hs] at hi ⊢
    exact (hget i (hlen ▸ hi)).symm
  · have hne : y ≠ w := fun e ↦ hy (e ▸ hw)
    have hlt : firstDiff y w < m :=
      Nat.lt_of_succ_le ((Finset.le_sup (f := fun w ↦ firstDiff y w + 1) hw).trans hm2)
    have := hwV (firstDiff y w) (by rw [hs, hlen]; exact hlt)
    rw [hs, hget _ hlt] at this
    exact apply_firstDiff_ne hne this.symm

private theorem exists_two_mem_V (n : ℕ) : ∃ z ∈ V n, ∃ w ∈ V n, z ≠ w := by
  let z : C := fun i ↦ (s n).getD i false
  refine ⟨z, fun _ _ ↦ rfl, update z (s n).length (!z (s n).length), fun i hi ↦ ?_, fun h ↦ ?_⟩
  · rw [update_of_ne hi.ne]
  · have := congrFun h (s n).length
    rw [update_self] at this
    exact (Bool.eq_not_self _).1 this

open scoped Classical in
private noncomputable def val (a b z : C) : ℝ := if z ∈ V (firstDiff a b) then 1 else 0

/-- The pairs formed by a parameter and a function of that parameter. -/
private def T : Set (C × (C × C → ℝ)) :=
  {q | (∀ p, q.2 p = 0 ∨ q.2 p = 1) ∧ (∀ b z, b ≠ q.1 → q.2 (b, z) = val q.1 b z) ∧
    ∀ z w, q.2 (q.1, z) = 1 → q.2 (q.1, w) = 1 → z = w}

open scoped Classical in
private noncomputable def fn (a : C) (o : Option C) : C × C → ℝ := fun p ↦
  if p.1 = a then (if o = some p.2 then 1 else 0) else val a p.1 p.2

private theorem fn_mem (a : C) (o : Option C) : (a, fn a o) ∈ T := by
  refine ⟨fun p ↦ ?_, fun b z hb ↦ ite_eq_right hb, fun z w hz hw ↦ ?_⟩
  · change fn a o p = 0 ∨ fn a o p = 1
    unfold fn val
    split_ifs <;> simp
  · simp only [fn, ite_true] at hz hw
    split_ifs at hz with h1
    · split_ifs at hw with h2
      · exact Option.some_injective _ (h1.symm.trans h2)
      · exact absurd hw zero_ne_one
    · exact absurd hz zero_ne_one

private theorem isClosed_T : IsClosed T := by
  refine isClosed_of_closure_subset fun q hq ↦ ?_
  have h01 : IsClosed {q : C × (C × C → ℝ) | ∀ p, q.2 p = 0 ∨ q.2 p = 1} := by
    simp only [ofPred_forall, ofPred_or]
    exact isClosed_iInter fun p ↦
      (isClosed_eq ((continuous_apply p).comp continuous_snd) continuous_const).union
        (isClosed_eq ((continuous_apply p).comp continuous_snd) continuous_const)
  have h1 : ∀ p, q.2 p = 0 ∨ q.2 p = 1 :=
    closure_minimal (show T ⊆ {q | ∀ p, q.snd p = 0 ∨ q.snd p = 1} from fun _ hr ↦ hr.left)
      h01 hq
  refine ⟨h1, fun b z hb ↦ ?_, fun z w hz hw ↦ ?_⟩
  · let n := firstDiff q.1 b + 1
    have hO : IsOpen (cylinder q.1 n ×ˢ (univ : Set (C × C → ℝ))) :=
      (isOpen_cylinder _ _ _).prod isOpen_univ
    have hcl : IsClosed {h : C × (C × C → ℝ) | h.2 (b, z) = val q.1 b z} :=
      isClosed_eq ((continuous_apply _).comp continuous_snd) continuous_const
    have : q ∈ closure (cylinder q.1 n ×ˢ univ ∩ T) :=
      hO.inter_closure ⟨⟨self_mem_cylinder _ _, mem_univ _⟩, hq⟩
    refine closure_minimal (fun r hr ↦ ?_) hcl this
    obtain ⟨⟨hr1, -⟩, hr2⟩ := hr
    obtain ⟨hne, hfd⟩ := firstDiff_stable (Ne.symm hb) (Nat.lt_succ_self _) hr1
    change r.2 (b, z) = val q.1 b z
    rw [hr2.2.1 b z hne.symm, val, val, hfd]
  · by_contra hzw
    obtain ⟨N, hN⟩ := eventually_separates hzw
    let O : Set (C × (C × C → ℝ)) := cylinder q.1 N ×ˢ
      ({h | 1 / 2 < h (q.1, z)} ∩ {h | 1 / 2 < h (q.1, w)})
    have hO : IsOpen O := (isOpen_cylinder _ _ _).prod
      ((isOpen_lt continuous_const (continuous_apply _)).inter
        (isOpen_lt continuous_const (continuous_apply _)))
    have hqO : q ∈ O := by
      refine ⟨self_mem_cylinder _ _, ?_, ?_⟩
      · change 1 / 2 < q.2 (q.1, z)
        rw [hz]
        norm_num
      · change 1 / 2 < q.2 (q.1, w)
        rw [hw]
        norm_num
    obtain ⟨r, ⟨hr1, hrz, hrw⟩, hr⟩ := mem_closure_iff.1 hq O hO hqO
    change 1 / 2 < r.2 (q.1, z) at hrz
    change 1 / 2 < r.2 (q.1, w) at hrw
    have one : ∀ p, 1 / 2 < r.2 p → r.2 p = 1 := fun p hp ↦
      (hr.1 p).resolve_left fun h ↦ by
        rw [h] at hp
        norm_num at hp
    by_cases he : r.1 = q.1
    · rw [← he] at hrz hrw
      exact hzw (hr.2.2 z w (one _ hrz) (one _ hrw))
    · have hfd : N ≤ firstDiff r.1 q.1 :=
        (mem_cylinder_iff_le_firstDiff he _).1 hr1
      have mem : ∀ x, 1 / 2 < r.2 (q.1, x) → x ∈ V (firstDiff r.1 q.1) := by
        intro x hx
        rw [hr.2.1 q.1 x (Ne.symm he), val] at hx
        split_ifs at hx with h
        · exact h
        · norm_num at hx
      exact hN _ hfd (mem z hrz) (mem w hrw)

private theorem isCompact_T : IsCompact T := by
  have hc : IsCompact ((univ : Set C) ×ˢ univ.pi fun _ : C × C ↦ Icc (0 : ℝ) 1) :=
    isCompact_univ.prod (isCompact_univ_pi fun _ ↦ isCompact_Icc)
  refine hc.of_isClosed_subset isClosed_T fun q hq ↦ ⟨mem_univ _, fun p _ ↦ ?_⟩
  rcases hq.1 p with h | h <;> rw [h] <;> simp

private def S : Set (C × C → ℝ) := Prod.snd '' T

private theorem param_unique {a a' : C} {h : C × C → ℝ} (ha : (a, h) ∈ T) (ha' : (a', h) ∈ T) :
    a = a' := by
  by_contra hne
  obtain ⟨z, hz, w, hw, hzw⟩ := exists_two_mem_V (firstDiff a' a)
  refine hzw (ha.2.2 z w ?_ ?_)
  · exact (ha'.2.1 a z hne).trans (ite_eq_left hz)
  · exact (ha'.2.1 a w hne).trans (ite_eq_left hw)

private instance : CompactSpace T := isCompact_iff_compactSpace.1 isCompact_T

private instance : CompactSpace S :=
  isCompact_iff_compactSpace.1 (isCompact_T.image continuous_snd)

private noncomputable def toS (q : T) : S := ⟨q.val.snd, q.val, q.property, rfl⟩

private theorem toS_bijective : Bijective toS := by
  constructor
  · rintro ⟨⟨a, h⟩, ha⟩ ⟨⟨a', h'⟩, ha'⟩ e
    obtain rfl : h = h' := congrArg Subtype.val e
    obtain rfl := param_unique ha ha'
    rfl
  · rintro ⟨h, q, hq, rfl⟩
    exact ⟨⟨q, hq⟩, rfl⟩

private noncomputable def homeo : T ≃ₜ S :=
  Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective toS toS_bijective)
    (Continuous.subtype_mk (continuous_snd.comp continuous_subtypeVal) _)

private noncomputable def par (k : S) : C := (homeo.symm k).val.fst

private theorem continuous_par : Continuous par :=
  continuous_fst.comp (continuous_subtypeVal.comp homeo.symm.continuous)

private theorem mem_par (k : S) : (par k, k.val) ∈ T := by
  have h : toS (homeo.symm k) = k := homeo.apply_symm_apply k
  have h2 : (homeo.symm k).val.snd = k.val := congrArg Subtype.val h
  rw [← h2]
  exact (homeo.symm k).property

private noncomputable def pt (a : C) (o : Option C) : S := ⟨fn a o, _, fn_mem a o, rfl⟩

private theorem par_pt (a : C) (o : Option C) : par (pt a o) = a :=
  param_unique (mem_par (pt a o)) (fn_mem a o)

open scoped Classical in
private theorem exists_eq_pt (k : S) : ∃ a o, k = pt a o := by
  obtain ⟨a, ha⟩ : ∃ a, (a, k.val) ∈ T := ⟨_, mem_par k⟩
  have key : ∀ o : Option C, (∀ z, k.val (a, z) = if o = some z then 1 else 0) → k = pt a o := by
    intro o ho
    refine Subtype.ext (funext fun ⟨b, z⟩ ↦ ?_)
    change k.val (b, z) = fn a o (b, z)
    unfold fn
    split_ifs with hb h
    · dsimp only at hb h
      rw [hb, ho, ite_eq_left h]
    · dsimp only at hb h
      rw [hb, ho, ite_eq_right h]
    · exact (show k.val (b, z) = val a b z from ha.right.left b z hb)
  by_cases h : ∃ y, k.val (a, y) = 1
  · obtain ⟨y, hy⟩ := h
    refine ⟨a, some y, key _ fun z ↦ ?_⟩
    split_ifs with hz
    · rw [← Option.some_injective _ hz]
      exact hy
    · exact (ha.1 (a, z)).resolve_right fun h1 ↦ hz (congrArg some (ha.2.2 y z hy h1))
  · refine ⟨a, none, key _ fun z ↦ ?_⟩
    rw [ite_eq_right (by simp)]
    exact (ha.1 (a, z)).resolve_right fun h1 ↦ h ⟨z, h1⟩

private theorem exists_finset_nhds {U : Set S} (hU : IsOpen U) {k : S} (hk : k ∈ U) :
    ∃ I : Finset (C × C), ∀ k' : S, (∀ p ∈ I, k'.val p = k.val p) → k' ∈ U := by
  obtain ⟨U', hU', rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hU' k.val hk
  exact ⟨I, fun k' h ↦ hsub fun p hp ↦ (h p hp).symm ▸ (hu p hp).2⟩

/-- Every nonempty open set contains all the fibers over a nonempty open set of parameters. -/
private theorem exists_fibers {U : Set S} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ W : Set C, IsOpen W ∧ W.Nonempty ∧ par ⁻¹' W ⊆ U := by
  classical
  obtain ⟨k, hk⟩ := hne
  obtain ⟨I, hI⟩ := exists_finset_nhds hU hk
  set a := par k with ha_def
  have ha : (a, k.val) ∈ T := mem_par k
  obtain ⟨y, hy⟩ : ∃ y : C, ∀ z ∈ I.image Prod.snd, k.val (a, z) = if z = y then 1 else 0 := by
    by_cases h : ∃ y, k.val (a, y) = 1
    · obtain ⟨y, hy⟩ := h
      refine ⟨y, fun z _ ↦ ?_⟩
      split_ifs with hz
      · rw [hz]
        exact hy
      · exact (ha.1 (a, z)).resolve_right fun h1 ↦ hz (ha.2.2 z y h1 hy)
    · obtain ⟨y, hy⟩ := Infinite.exists_notMem_finset (I.image Prod.snd)
      refine ⟨y, fun z hz ↦ ?_⟩
      rw [ite_eq_right fun e : z = y ↦ hy (e ▸ hz)]
      exact (ha.1 (a, z)).resolve_right fun h1 ↦ h ⟨z, h1⟩
  obtain ⟨n, hn, hyn, hF⟩ := exists_mem_V y ((I.image Prod.snd).erase y)
    (Finset.notMem_erase _ _) (I.sup fun p ↦ firstDiff a p.1)
  refine ⟨cylinder a n ∩ {x | x n ≠ a n}, ?_, ?_, ?_⟩
  · exact (isOpen_cylinder _ _ _).inter
      (show IsOpen ((fun x : C ↦ x n) ⁻¹' {a n}ᶜ) from
        isOpen_compl_singleton.preimage (continuous_apply n))
  · refine ⟨update a n (!a n), fun i hi ↦ update_of_ne hi.ne _ _, ?_⟩
    simp
  · rintro k' ⟨hx1, hx2⟩
    refine hI k' fun ⟨b, z⟩ hp ↦ ?_
    have hk' : ∀ b z, b ≠ par k' → k'.val (b, z) = val (par k') b z := (mem_par k').right.left
    by_cases hb : b = a
    · subst hb
      have hz : z ∈ I.image Prod.snd := Finset.mem_image_of_mem Prod.snd hp
      have hfd : firstDiff (par k') a = n :=
        firstDiff_eq (fun i hi ↦ hx1 i hi) hx2
      have hne : a ≠ par k' := fun e ↦ hx2 (by rw [← e])
      rw [hk' a z hne, val, hfd, hy z hz]
      refine if_congr ⟨fun h ↦ ?_, fun h ↦ h ▸ hyn⟩ rfl rfl
      by_contra hzy
      exact hF z (Finset.mem_erase.2 ⟨hzy, hz⟩) h
    · have hlt : firstDiff a b < n :=
        (Finset.le_sup (f := fun p : C × C ↦ firstDiff a p.1) hp).trans_lt hn
      obtain ⟨hne, hfd⟩ := firstDiff_stable (Ne.symm hb) hlt hx1
      have hk2 : k.val (b, z) = val a b z := ha.right.left b z hb
      rw [hk' b z hne.symm, hk2, val, val, hfd]

private theorem not_isGδ_pt (a : C) : ¬ IsGδ ({pt a none} : Set S) := by
  classical
  intro h
  obtain ⟨U, hU, he⟩ := isGδ_iff_eq_iInter_nat.1 h
  have hmem : ∀ n, pt a none ∈ U n := mem_iInter.1 (he ▸ mem_singleton (pt a none))
  choose I hI using fun n ↦ exists_finset_nhds (hU n) (hmem n)
  have hc : (⋃ n, ((I n).image Prod.snd : Set C)).Countable :=
    countable_iUnion fun n ↦ (Finset.countable_toSet _)
  have : Uncountable C := by
    rw [← Cardinal.aleph0_lt_mk_iff]
    simpa using Cardinal.cantor Cardinal.aleph0
  obtain ⟨y, hy⟩ : ∃ y : C, y ∉ ⋃ n, ((I n).image Prod.snd : Set C) := by
    by_contra h'
    push Not at h'
    exact not_countable_univ (hc.mono fun y _ ↦ h' y)
  have hin : pt a (some y) ∈ ⋂ n, U n := by
    refine mem_iInter.2 fun n ↦ hI n _ fun ⟨b, z⟩ hp ↦ ?_
    change fn a (some y) (b, z) = fn a none (b, z)
    have hz : z ≠ y := fun e ↦
      hy (mem_iUnion.2 ⟨n, e ▸ Finset.mem_image_of_mem Prod.snd hp⟩)
    simp [fn, Ne.symm hz]
  rw [← he, mem_singleton_iff] at hin
  have := congrFun (congrArg Subtype.val hin) (a, y)
  change fn a (some y) (a, y) = fn a none (a, y) at this
  simp [fn] at this

private theorem baireOne (a : C) (o : Option C) :
    ∃ f : ℕ → C(C × C, ℝ), ∀ p, Tendsto (fun n ↦ f n p) atTop (𝓝 (fn a o p)) := by
  classical
  let g : ℕ → C × C → ℝ := fun m p ↦
    if p.1 ∈ cylinder a m then
      (if ∃ y, o = some y ∧ p.2 ∈ cylinder y m then 1 else 0)
    else val a p.1 p.2
  have hg : ∀ m, Continuous (g m) := by
    intro m
    refine IsLocallyConstant.continuous ((IsLocallyConstant.iff_exists_open _).2 fun p ↦ ?_)
    let M := max m ((Finset.range m).sup fun k ↦ (s k).length)
    refine ⟨cylinder p.1 m ×ˢ cylinder p.2 M,
      (isOpen_cylinder _ _ _).prod (isOpen_cylinder _ _ _),
      ⟨self_mem_cylinder _ _, self_mem_cylinder _ _⟩, fun q ⟨hq1, hq2⟩ ↦ ?_⟩
    have hcyl : cylinder q.1 m = cylinder p.1 m := mem_cylinder_iff_eq.1 hq1
    have hb : q.1 ∈ cylinder a m ↔ p.1 ∈ cylinder a m := by
      refine ⟨fun h i hi ↦ ?_, fun h i hi ↦ ?_⟩
      · exact (hq1 i hi).symm.trans (h i hi)
      · exact (hq1 i hi).trans (h i hi)
    by_cases h : p.1 ∈ cylinder a m
    · have h2 : ∀ y : C, q.2 ∈ cylinder y m ↔ p.2 ∈ cylinder y m := by
        intro y
        have e : ∀ i < m, q.2 i = p.2 i := fun i hi ↦ hq2 i (hi.trans_le (le_max_left _ _))
        exact ⟨fun h i hi ↦ (e i hi).symm.trans (h i hi), fun h i hi ↦ (e i hi).trans (h i hi)⟩
      simp only [g, ite_eq_left h, ite_eq_left (hb.2 h), h2]
    · obtain ⟨i, hi, hne⟩ : ∃ i < m, p.1 i ≠ a i := by
        by_contra h'
        push Not at h'
        exact h h'
      have hap : a ≠ p.1 := fun e ↦ hne (by rw [e])
      have hfd : firstDiff a p.1 < m := by
        refine lt_of_le_of_lt (not_lt.1 fun hlt ↦ hne ?_) hi
        exact (apply_eq_of_lt_firstDiff hlt).symm
      have hfq : firstDiff a q.1 = firstDiff a p.1 := by
        rw [firstDiff_comm a p.1] at hfd ⊢
        rw [firstDiff_comm a q.1]
        exact (firstDiff_stable hap.symm hfd hq1).2
      have hlen : (s (firstDiff a p.1)).length ≤ M :=
        (Finset.le_sup (f := fun k ↦ (s k).length) (Finset.mem_range.2 hfd)).trans
          (le_max_right _ _)
      have hV : q.2 ∈ V (firstDiff a p.1) ↔ p.2 ∈ V (firstDiff a p.1) := by
        have e : ∀ i < (s (firstDiff a p.1)).length, q.2 i = p.2 i :=
          fun i hi ↦ hq2 i (hi.trans_le hlen)
        exact ⟨fun h i hi ↦ (e i hi).symm.trans (h i hi), fun h i hi ↦ (e i hi).trans (h i hi)⟩
      simp only [g, ite_eq_right h, ite_eq_right (mt hb.1 h), val, hfq, hV]
  refine ⟨fun m ↦ ⟨g m, hg m⟩, fun ⟨b, z⟩ ↦ tendsto_const_nhds.congr' ?_⟩
  change (fun _ ↦ fn a o (b, z)) =ᶠ[atTop] fun m ↦ g m (b, z)
  by_cases hb : b = a
  · subst hb
    by_cases ho : o = some z
    · refine Eventually.of_forall fun m ↦ ?_
      have h1 : ∃ y, o = some y ∧ z ∈ cylinder y m := ⟨z, ho, self_mem_cylinder _ _⟩
      simp only [g, fn, ite_true, ite_eq_left (self_mem_cylinder b m), ite_eq_left ho,
        ite_eq_left h1]
    · have hev : ∀ᶠ m in atTop, ¬ ∃ y, o = some y ∧ z ∈ cylinder y m := by
        cases o with
        | none => simp
        | some y =>
          obtain ⟨i, hi⟩ := Function.ne_iff.1 fun e : y = z ↦ ho (congrArg some e)
          filter_upwards [eventually_gt_atTop i] with m hm
          rintro ⟨y', hy', hz⟩
          obtain rfl := Option.some_injective _ hy'
          exact hi (hz i hm).symm
      filter_upwards [hev] with m hm
      simp only [g, fn, ite_true, ite_eq_left (self_mem_cylinder b m), ite_eq_right ho,
        ite_eq_right hm]
  · obtain ⟨i, hi⟩ := Function.ne_iff.1 hb
    filter_upwards [eventually_gt_atTop i] with m hm
    have h : b ∉ cylinder a m := fun h ↦ hi (h i hm)
    simp only [g, fn, ite_eq_right hb, ite_eq_right h]

private theorem isRosenthalCompact : IsRosenthalCompact S := by
  refine ⟨inferInstance, inferInstance, C × C, inferInstance, Subtype.val, inferInstance,
    IsEmbedding.subtypeVal, fun k ↦ ?_⟩
  obtain ⟨a, o, rfl⟩ := exists_eq_pt k
  exact baireOne a o

theorem disproved : ¬ RosenthalCompactGDeltaPointsComeagre := by
  intro H
  have h : {x : S | ¬ IsGδ ({x} : Set S)}ᶜ ∈ residual S := H S isRosenthalCompact
  obtain ⟨t, ht, htG, htd⟩ := mem_residual.1 h
  obtain ⟨U, hU, rfl⟩ := isGδ_iff_eq_iInter_nat.1 htG
  let O : ℕ → Set C := fun n ↦ ⋃₀ {W | IsOpen W ∧ par ⁻¹' W ⊆ U n}
  have hO : ∀ n, IsOpen (O n) := fun n ↦ isOpen_sUnion fun W hW ↦ hW.1
  have hd : ∀ n, Dense (O n) := by
    intro n
    refine dense_iff_inter_open.2 fun G hG ⟨x, hx⟩ ↦ ?_
    have hne : (par ⁻¹' G).Nonempty := ⟨pt x none, by rwa [mem_preimage, par_pt]⟩
    obtain ⟨W, hW, ⟨w, hw⟩, hsub⟩ := exists_fibers ((hU n).inter (hG.preimage continuous_par))
      (inter_comm (U n) _ ▸ (htd.mono (iInter_subset U n)).inter_open_nonempty _
        (hG.preimage continuous_par) hne)
    have hwG : w ∈ G := by
      have := (hsub (show pt w none ∈ par ⁻¹' W by rwa [mem_preimage, par_pt])).2
      rwa [mem_preimage, par_pt] at this
    exact ⟨w, hwG, W, ⟨hW, hsub.trans inter_subset_left⟩, hw⟩
  obtain ⟨a, ha⟩ := (dense_iInter_of_isOpen_nat hO hd).nonempty
  have hin : pt a none ∈ ⋂ n, U n := by
    refine mem_iInter.2 fun n ↦ ?_
    obtain ⟨W, hW, haW⟩ := mem_iInter.1 ha n
    exact hW.2 (by rwa [mem_preimage, par_pt])
  exact ht hin (not_isGδ_pt a)

end TopologyByExample.OpenProblems.Resolved.TbeOp0574
