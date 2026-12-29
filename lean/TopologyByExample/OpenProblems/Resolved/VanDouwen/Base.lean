/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Topology.Instances.ZMod
public import TopologyByExample.OpenProblems.Resolved.TowerCH

/-!
# Two arrays in a countable Boolean group

The first array consists of null rows. The second consists of closed discrete
rows. In the initial topology all sufficiently high rows of this second array
are contained in any given neighbourhood of zero. We shall refine the
topology while keeping a tail of each sufficiently high row there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.VanDouwen

open TopologicalSpace
open Cardinal hiding univ

/-- The scalar field of the Boolean group. -/
abbrev F := ZMod 2
/-- A row of finite binary support. -/
abbrev D := ℕ →₀ F

/-- View the entire row as a discrete factor. -/
scoped instance : TopologicalSpace D := ⊥
scoped instance : DiscreteTopology D := ⟨rfl⟩

/-- The ambient product for the initial topology. -/
abbrev P := ((ℕ × ℕ) → F) × (ℕ → D)

/-- The finite-support subgroup with the metrizable initial topology. -/
def group : AddSubgroup P where
  carrier := {x | {i | x.1 i ≠ 0}.Finite ∧ {r | x.2 r ≠ 0}.Finite}
  zero_mem' := by simp
  add_mem' := by
    rintro x y ⟨hx,hx'⟩ ⟨hy,hy'⟩
    refine ⟨(hx.union hy).subset ?_,(hx'.union hy').subset ?_⟩
    · intro i hi
      by_contra he
      simp only [mem_union,mem_ofPred,ne_eq,not_or,not_not] at he
      exact hi (by simp [he])
    · intro i hi
      by_contra he
      simp only [mem_union,mem_ofPred,ne_eq,not_or,not_not] at he
      exact hi (by simp [he])
  neg_mem' := by
    rintro x ⟨h,h'⟩
    simpa using And.intro h h'

/-- The underlying countable group. -/
abbrev G := ↥group

instance countable_group : Countable G := by
  let e (x : G) := (Finsupp.ofSupportFinite x.val.1 x.property.1,
    Finsupp.ofSupportFinite x.val.2 x.property.2)
  refine Injective.countable (f := e) fun x y h ↦ ?_
  obtain ⟨h₁,h₂⟩ := Prod.mk.inj h
  exact Subtype.ext (Prod.ext (congrArg DFunLike.coe h₁) (congrArg DFunLike.coe h₂))

theorem twice (x : G) : x + x = 0 := by
  have h : ∀ a : F, a + a = 0 := by decide
  exact Subtype.ext (Prod.ext (funext fun i ↦ h _) (funext fun i ↦ Finsupp.ext fun j ↦ h _))

/-- The array of null rows. -/
def u (r k : ℕ) : G :=
  ⟨(Pi.single (r,k) 1,0), (finite_singleton (r,k)).subset (by
    intro i hi
    exact by_contra fun h ↦ hi (Pi.single_eq_of_ne (show i ≠ (r,k) from h) _)),by simp⟩

/-- The array of discrete rows. -/
def d (r k : ℕ) : G :=
  ⟨(0,Pi.single r (Finsupp.single k 1)),by simp, (finite_singleton r).subset (by
    intro i hi
    exact by_contra fun h ↦ hi (Pi.single_eq_of_ne (show i ≠ r from h) _))⟩

theorem u_coord (r k : ℕ) : (u r k).val.1 (r,k) = 1 := Pi.single_eq_same ..

theorem u_ne (r k : ℕ) : u r k ≠ 0 := by
  intro h
  have he := u_coord r k
  rw [h] at he
  exact zero_ne_one he

theorem d_coord (r k : ℕ) : (d r k).val.2 r = Finsupp.single k 1 := Pi.single_eq_same ..

theorem u_null (r : ℕ) : Tendsto (u r) atTop (𝓝 0) := by
  refine tendsto_subtype_rng.mpr (Tendsto.prodMk_nhds (tendsto_pi_nhds.mpr ?_)
    tendsto_const_nhds)
  intro i
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop i.2] with k hk
  symm
  exact Pi.single_eq_of_ne (show i ≠ (r,k) from fun h ↦ hk.ne (congrArg Prod.snd h)) _

/-- Every high enough row contains a tail inside the set. -/
def Rows (V : Set G) : Prop := ∀ᶠ r in atTop, ∀ᶠ k in atTop, d r k ∈ V

theorem rows_of_nhds {V : Set G} (hv : V ∈ 𝓝 (0 : G)) : Rows V := by
  have h (f : ℕ → ℕ) : Tendsto (fun r ↦ d r (f r)) atTop (𝓝 0) := by
    refine tendsto_subtype_rng.mpr (Tendsto.prodMk_nhds tendsto_const_nhds
      (tendsto_pi_nhds.mpr ?_))
    intro i
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop i] with r hr
    symm
    exact Pi.single_eq_of_ne hr.ne _
  classical
  let f (r : ℕ) := if he : ∃ k, d r k ∉ V then he.choose else 0
  refine ((h f).eventually hv).mono fun r hr ↦ Eventually.of_forall fun k ↦ ?_
  by_contra he
  have hx : ∃ k, d r k ∉ V := ⟨k,he⟩
  change d r (f r) ∈ V at hr
  exact hx.choose_spec (by simpa only [f,dite_eq_left hx] using hr)

theorem row_zero {z : ℕ → G} (hz : Tendsto z atTop (𝓝 0)) (r : ℕ) :
    ∀ᶠ n in atTop, (z n).val.2 r = 0 :=
  (tendsto_pi_nhds.mp (tendsto_subtype_rng.mp hz).snd_nhds r).eventually
    ((isOpen_discrete ({0} : Set D)).mem_nhds rfl)

end TopologyByExample.OpenProblems.Resolved.VanDouwen
