/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoGroupRecursion
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Separation.Hausdorff

/-!
# The topology induced by the completed family of characters

Each neighbourhood contains the set of points agreeing with the centre
on finitely many characters. In particular the group is Hausdorff and
precompact. Meeting all such neighbourhoods is precisely the closure
condition targeted in the construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.RamseyGroup

variable (h : CardinalCharacteristics.pseudoIntersectionNumber = Cardinal.continuum)

/-- The countable Boolean group equipped with its topology under 𝔭 = 𝔠. -/
def Carrier (_h : CardinalCharacteristics.pseudoIntersectionNumber = Cardinal.continuum) := V

instance : AddCommGroup (Carrier h) := inferInstanceAs (AddCommGroup V)
instance : Countable (Carrier h) := inferInstanceAs (Countable V)

/-- The chosen family of continuous characters. -/
def characters := (complete h).choose

theorem spec : Complete (characters h) := (complete h).choose_spec

/-- The identity map to the abstract group of finite vectors. -/
def vec : Carrier h ≃+ V where
  toFun x := x
  invFun v := v
  left_inv _ := rfl
  right_inv _ := rfl
  map_add' _ _ := rfl

instance : Infinite (Carrier h) :=
  Infinite.of_injective (fun n : ℕ ↦ (vec h).symm (e (0, n)))
    (fun _ _ he ↦ (Prod.mk.inj (e_injective ((vec h).symm.injective he))).2)

theorem boolean (x : Carrier h) : x + x = 0 := by
  apply (vec h).injective
  rw [map_add, map_zero]
  exact Finsupp.ext fun _ ↦ (by decide : ∀ a : F, a + a = 0) _

/-- The map defining the initial topology. -/
def eval : Carrier h →+ (characters h → F) where
  toFun x c := c.val (vec h x)
  map_zero' := funext fun _ ↦ map_zero _
  map_add' _ _ := funext fun _ ↦ map_add _ _ _

instance : TopologicalSpace (Carrier h) := TopologicalSpace.induced (eval h) inferInstance

instance : IsTopologicalAddGroup (Carrier h) := isTopologicalAddGroup_induced (eval h)

theorem embedding : IsEmbedding (eval h) := by
  refine ⟨⟨rfl⟩, fun x y he ↦ (vec h).injective (Finsupp.ext fun t ↦ ?_)⟩
  exact congrFun he ⟨coord t, (spec h).coords t⟩

instance : T2Space (Carrier h) := (embedding h).t2Space

/-- Convergence along any filter is eventual agreement separately on
each character. -/
theorem tends {ι : Type*} {l : Filter ι} {f : ι → Carrier h} {x : Carrier h} :
    Tendsto f l (𝓝 x) ↔ ∀ c ∈ characters h, ∀ᶠ i in l, c (vec h (f i)) = c (vec h x) := by
  rw [(embedding h).tendsto_nhds_iff, tendsto_pi_nhds]
  simp only [nhds_discrete, tendsto_pure]
  exact ⟨fun hf c hc ↦ hf ⟨c, hc⟩, fun hf c ↦ hf c.val c.property⟩

theorem agreement (x : Carrier h) {s : Set C} (hs : s ⊆ characters h) (hf : s.Finite) :
    {y | ∀ c ∈ s, c (vec h y) = c (vec h x)} ∈ 𝓝 x :=
  (eventually_all_finite hf).mpr fun c hc ↦ (tends h).mp tendsto_id c (hs hc)

/-- Each neighbourhood contains a finite intersection of fibres of
the evaluation map. -/
theorem basic {x : Carrier h} {U : Set (Carrier h)} (hu : U ∈ 𝓝 x) :
    ∃ s ⊆ characters h, s.Finite ∧
      ∀ y, (∀ c ∈ s, c (vec h y) = c (vec h x)) → y ∈ U := by
  by_contra hn
  have bad (s : Finset (characters h)) :
      ∃ y : Carrier h, (∀ c ∈ s, c.val (vec h y) = c.val (vec h x)) ∧ y ∉ U := by
    by_contra he
    refine hn ⟨Subtype.val '' (s : Set (characters h)), ?_, s.finite_toSet.image _,
      fun y hy ↦ by_contra fun he' ↦ he ⟨y, fun c hc ↦
        hy c.val (mem_image_of_mem _ hc), he'⟩⟩
    rintro _ ⟨c, _, rfl⟩
    exact c.property
  choose y hy he using bad
  have ht : Tendsto y atTop (𝓝 x) := (tends h).mpr fun c hc ↦
    (eventually_finset_mem_atTop (⟨c, hc⟩ : characters h)).mono fun s hs ↦ hy s _ hs
  obtain ⟨s, hs⟩ := (ht.eventually hu).exists
  exact he s hs

/-- Finitely many translates of any neighbourhood of zero cover the
whole group. -/
theorem precompact (U : Set (Carrier h)) (hu : U ∈ 𝓝 0) :
    ∃ s : Finset (Carrier h), ∀ x, ∃ g ∈ s, x - g ∈ U := by
  classical
  obtain ⟨s, -, hf, he⟩ := basic h hu
  have := hf.to_subtype
  let f (x : Carrier h) (c : s) := c.val (vec h x)
  choose g hg using fun t : range f ↦ t.property
  refine ⟨(finite_range g).toFinset, fun x ↦ ?_⟩
  let t : range f := ⟨f x, mem_range_self _⟩
  refine ⟨g t, (finite_range g).mem_toFinset.mpr (mem_range_self _),
    he _ fun c hc ↦ ?_⟩
  rw [map_sub, map_sub, map_zero, map_zero, sub_eq_zero]
  exact (congrFun (hg t) ⟨c, hc⟩).symm

/-- Every closure point is a sequential limit. -/
theorem frechet : FrechetUrysohnSpace (Carrier h) := by
  refine ⟨fun A x hx ↦ ?_⟩
  let T := {v : V | (vec h).symm v + x ∈ A}
  have ht : Adherent (characters h) T := by
    intro s hs hf
    obtain ⟨y, hy, he⟩ := mem_closure_iff_nhds.mp hx _ (agreement h x hs hf)
    refine ⟨vec h (y - x), ?_, fun c hc ↦ ?_⟩
    · change (vec h).symm (vec h (y - x)) + x ∈ A
      rwa [AddEquiv.symm_apply_apply, sub_add_cancel]
    rw [map_sub, map_sub, hy c hc, sub_self]
  obtain ⟨v, hv, hn⟩ := (spec h).sequence T ht
  refine ⟨fun i ↦ (vec h).symm (v i) + x, hv, (tends h).mpr fun c hc ↦ ?_⟩
  filter_upwards [hn c hc] with i hi
  rw [map_add, AddEquiv.apply_symm_apply, map_add, hi, zero_add]

end TopologyByExample.Alpha.RamseyGroup
