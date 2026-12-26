/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.MotionColor
public import TopologyByExample.OpenProblems.Resolved.LineProbe
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.SetTheory.Cardinal.Finsupp
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Order.Filter.Finite
import Mathlib.Order.Filter.AtTopBot.Finite
import Mathlib.Order.Filter.Cofinite

/-!
# Realizing finite patterns over an uncountable basis

Index the basis by natural-number levels, with a real label at each level.
A real can encode a finite table of colours on vectors. Adding a fresh unit
vector above all occupied levels records this table in its label. The result
uniquely specifies both the table and the input vector, even up to nonzero
scalar multiplication, since the last occupied coordinate has coefficient one.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter
open Cardinal hiding univ
open TopologyByExample.OpenProblems.Resolved.ContactRigid

namespace TopologyByExample.OpenProblems.Resolved.Motion.Wide

/-- A fresh level can carry an arbitrary finite table. -/
public abbrev I := ℕ × ℝ

variable {K : Type} [Field K] {Y G : Type}

public theorem decoder (K : Type) [Field K] [Countable K] :
    ∃ d : ℝ → (V I K →₀ Color), Function.Surjective d := by
  have hi : #I = 𝔠 := by
    rw [show I = (ℕ × ℝ) from rfl, mk_prod, lift_id, lift_id, mk_nat, mk_real,
      aleph0_mul_eq aleph0_le_continuum]
  have h : #(V I K →₀ Color) ≤ #ℝ := by
    rw [mk_finsupp_of_infinite, mk_real]
    refine max_le ?_ (mk_le_aleph0.trans aleph0_le_continuum)
    rw [mk_finsupp_of_infinite]
    exact max_le hi.le (mk_le_aleph0.trans aleph0_le_continuum)
  obtain ⟨i⟩ := h
  exact ⟨Function.invFun i, (Function.leftInverse_invFun i.injective).surjective⟩

/-- The support lies strictly below the specified level. -/
@[expose] public def Low (x : V I K) (i : I) : Prop :=
  ∀ j : I, i.1 ≤ j.1 → x j = 0

private theorem late (x : V I K) (a : ℝ) : ∀ᶠ n in atTop, Low x (n, a) := by
  filter_upwards [eventually_gt_atTop (x.support.sup Prod.fst)] with n hn j hj
  exact Finsupp.notMem_support_iff.mp fun h ↦
    (not_le_of_gt hn) (hj.trans (Finset.le_sup (f := Prod.fst) h))

public theorem last_one {x : V I K} {i : I} (h : Low x i) :
    (x + basis K i) i = 1 := by
  rw [Finsupp.add_apply, h _ le_rfl, zero_add]
  exact Finsupp.single_eq_same

public theorem shifted_ne {x : V I K} {i : I} (h : Low x i) : x + basis K i ≠ 0 :=
  fun he ↦ one_ne_zero ((last_one h).symm.trans (he ▸ rfl))

/-- The low vector together with a fresh coordinate recording a colour table. -/
public abbrev Test (K : Type) [Field K] := {p : I × V I K // Low p.2 p.1}

/-- Record a test point in the chosen model. -/
@[expose] public noncomputable def obs (j : V I K → Y) (p : Test K) := j (p.val.2 + basis K p.val.1)

/-- The support and any normalized vector can be read from its image. -/
@[expose] public def Reads (j : V I K → Y) : Prop :=
  ∀ x y : V I K, x ≠ 0 → y ≠ 0 → j x = j y →
    x.support = y.support ∧ ∀ i, x i = 1 → y i = 1 → x = y

public theorem obs_injective {j : V I K → Y} (hj : Reads j) :
    Function.Injective (obs j) := by
  rintro ⟨⟨i, x⟩, hx⟩ ⟨⟨k, y⟩, hy⟩ he
  change Low x i at hx
  change Low y k at hy
  obtain ⟨hs, hv⟩ := hj _ _ (shifted_ne hx) (shifted_ne hy) he
  have hik : i = k := by
    by_contra h
    rcases le_total i.1 k.1 with hle | hle
    · have hk : k ∈ (x + basis K i).support := hs.symm ▸
        Finsupp.mem_support_iff.mpr ((last_one hy).trans_ne one_ne_zero)
      exact (Finsupp.mem_support_iff.mp hk) (by
        rw [Finsupp.add_apply, hx _ hle, zero_add]; exact Finsupp.single_eq_of_ne (Ne.symm h))
    · have hi : i ∈ (y + basis K k).support := hs ▸
        Finsupp.mem_support_iff.mpr ((last_one hx).trans_ne one_ne_zero)
      exact (Finsupp.mem_support_iff.mp hi) (by
        rw [Finsupp.add_apply, hy _ hle, zero_add]; exact Finsupp.single_eq_of_ne h)
  subst k
  exact Subtype.ext (Prod.ext rfl (add_right_cancel (hv i (last_one hx) (last_one hy))))

public theorem decoder_off (K : Type) [Field K] [Countable K] :
    ∃ d : ℝ → (V I K →₀ Color), ∀ t, ∃ a ≠ 0, d a = t := by
  obtain ⟨d, h⟩ := decoder K
  refine ⟨Function.extend Real.exp d (fun _ ↦ 0), fun t ↦ ?_⟩
  obtain ⟨a, rfl⟩ := h t
  exact ⟨_, (Real.exp_pos a).ne', Real.exp_injective.extend_apply _ _ a⟩

/-- Realize the colour tables along sufficiently high levels of each nonzero label. -/
public theorem realize_tables [Infinite K] [Group G] [MulAction G Y]
    {l : Filter I} (hl : ∀ a : ℝ, Tendsto (fun n : ℕ ↦ (n, a)) atTop l)
    (j : V I K → Y) (hj : Reads j)
    (u : G → actionOn l K) (hu : Function.Injective u)
    (act : ∀ (g : G) (x : V I K), x ≠ 0 → g • j x = j (u g • x))
    (d : ℝ → (V I K →₀ Color)) (hd : ∀ t, ∃ a ≠ 0, d a = t)
    {c : Y → Color}
    (hc : ∀ p : Test K, p.val.1.1 ≠ 0 → p.val.1.2 ≠ 0 → c (obs j p) = d p.val.1.2 p.val.2) :
    Rich G c univ := by
  classical
  intro t f s hs
  let T := t.image u
  obtain ⟨x, hx⟩ := avoid (T ×ˢ T)
  let e (g : t) := u g.val • x
  have he : Function.Injective e := by
    intro a b hab
    by_contra hn
    exact hx (u a.val, u b.val) (Finset.mem_product.mpr
      ⟨Finset.mem_image_of_mem _ a.property, Finset.mem_image_of_mem _ b.property⟩)
      (fun h ↦ hn (Subtype.ext (hu h))) hab
  let v := Function.extend e (fun a ↦ f a.val) (fun _ ↦ (0, 0))
  let B := t.image (fun g ↦ u g • x)
  let table : V I K →₀ Color := Finsupp.onFinset B (fun z ↦ if z ∈ B then v z else 0)
    (fun z hz ↦ by_contra fun h ↦ hz (ite_eq_right h))
  obtain ⟨a, hne, ha⟩ := hd table
  have hv (g : G) (hg : g ∈ t) : d a (u g • x) = f g := by
    have hb : u g • x ∈ B := Finset.mem_image_of_mem _ hg
    rw [ha, show table (u g • x) = v (u g • x) from ite_eq_left hb]
    exact he.extend_apply _ _ ⟨g, hg⟩
  have h1 := (eventually_all_finset t).mpr fun g _ ↦ late (u g • x) a
  have h2 := (eventually_all_finset t).mpr fun g _ ↦ fixed_basis (u g)
  have h3 := (hl a).eventually h2
  have ho := obs_injective hj
  have hb := (hs.preimage ho.injOn).image (fun p ↦ p.val.1.1)
  have hb' : ∀ᶠ n in atTop, n ∉ (fun p ↦ p.val.1.1) '' (obs j ⁻¹' s) :=
    Nat.cofinite_eq_atTop ▸ hb.compl_mem_cofinite
  obtain ⟨n, hn, ht, hg, hm, hn'⟩ :=
    ((late x a).and (h1.and (h3.and (hb'.and (eventually_gt_atTop 0))))).exists
  refine ⟨j (x + basis K (n, a)), mem_univ _, ?_, fun g h ↦ ?_⟩
  · exact fun he ↦ hm ⟨⟨⟨(n, a), x⟩, hn⟩, he, rfl⟩
  · rw [act g _ (shifted_ne hn), hg g h x]
    exact (hc ⟨⟨(n, a), u g • x⟩, ht g h⟩ hn'.ne' hne).trans (hv g h)

private theorem patterns [Countable K] [Infinite K] [Group G] [MulAction G Y]
    (j : V I K → Y) (hj : Reads j)
    (u : G → actionOn (cofinite : Filter I) K) (hu : Function.Injective u)
    (act : ∀ (g : G) (x : V I K), x ≠ 0 → g • j x = j (u g • x)) :
    ∃ c : Y → Color, Rich G c univ := by
  classical
  obtain ⟨d, hd⟩ := decoder_off K
  have hl (a : ℝ) : Tendsto (fun n : ℕ ↦ (n, a)) atTop cofinite := by
    rw [← Nat.cofinite_eq_atTop]
    exact (show Function.Injective (fun n : ℕ ↦ (n, a)) from
      fun _ _ h ↦ (Prod.mk.inj h).1).tendsto_cofinite
  refine ⟨Function.extend (obs j) (fun p ↦ d p.val.1.2 p.val.2) (fun _ ↦ (0, 0)),
    realize_tables hl j hj u hu act d hd fun p _ _ ↦ ?_⟩
  exact (obs_injective hj).extend_apply (fun p ↦ d p.val.1.2 p.val.2) (fun _ ↦ (0, 0)) p

/-- Finite colour patterns on affine motions. -/
public theorem rich (K : Type) [Field K] [Countable K] [Infinite K] :
    ∃ c : V I K → Color, Rich (actionOn (cofinite : Filter I) K) c univ := by
  refine patterns id ?_ id Function.injective_id (fun _ _ _ ↦ rfl)
  rintro x y _ _ (h : x = y)
  exact ⟨congrArg Finsupp.support h, fun _ _ _ ↦ h⟩

/-- Finite colour patterns on projective motions. -/
public theorem rich_line (K : Type) [Field K] [Countable K] [Infinite K] :
    ∃ c : Line.POn I K → Color, Rich (Line.groupOn (cofinite : Filter I) K) c univ := by
  refine patterns Line.proj ?_ Subtype.val Subtype.val_injective
    (fun g _ h ↦ Line.smul_proj g h)
  intro x y hx hy e
  refine ⟨?_, fun _ h k ↦ Line.same_top (h.trans_ne one_ne_zero) (h.trans k.symm) e⟩
  rw [Line.proj_ne hx, Line.proj_ne hy, Projectivization.mk_eq_mk_iff] at e
  obtain ⟨a, ha⟩ := e
  rw [← ha]
  change ((a : K) • y).support = y.support
  exact Finsupp.support_smul_eq a.ne_zero

end TopologyByExample.OpenProblems.Resolved.Motion.Wide
