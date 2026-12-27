/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CofinitePathTests
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.TinyBundle029
import TopologyByExample.Operators.Product
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# A locally arc-connected prespectral cube without the Fréchet–Urysohn property

Use repeated copies of the tests of closed sets as coordinates of a cofinite
cube. A path in a basic box can record these tests in its fibres, leaving one
coordinate free to separate the ends of the interval. The tests then recover
the topology of the interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter unitInterval

namespace TopologyByExample.CofiniteCube

/-- The cube has infinitely many coordinates for each test of closed sets. -/
abbrev Space := ℝ × Test → Colour

private def middleTest (M : Set I) (hM : IsClosed M) (h₀ : 0 ∉ M) (h₁ : 1 ∉ M) :
    Test :=
  ⟨{0}, {1}, M, isClosed_singleton, isClosed_singleton, hM, rfl, rfl,
    disjoint_singleton.mpr zero_ne_one, disjoint_singleton_left.mpr h₀,
    disjoint_singleton_left.mpr h₁⟩

private theorem embedding {f : I → Space} {p q c : Space} {T : ℝ × Test → Test}
    (hc : Continuous f) (hs : Function.Surjective T) {d : ℝ × Test} (hd : p d ≠ q d)
    {a b : I} (ha : 0 < a) (hb : b < 1) (hleft : (T d).left = Iic a)
    (hright : (T d).right = Ici b) (h₀ : f 0 = p) (h₁ : f 1 = q)
    (hcp : ∀ j, c j ≠ p j) (hcq : ∀ j, c j ≠ q j)
    (hl : ∀ j, ∀ t ∈ (T j).left, f t j = p j)
    (hr : ∀ j, ∀ t ∈ (T j).right, f t j = q j)
    (hm : ∀ j, ∀ t ∈ (T j).middle, f t j = c j)
    (hoff : ∀ j t, t ∉ (T j).left → t ∉ (T j).right → f t j ≠ p j ∧ f t j ≠ q j) :
    IsEmbedding f := by
  refine IsInducing.isEmbedding (isInducing_iff_nhds.mpr fun x ↦ le_antisymm
    (tendsto_iff_comap.mp (hc.tendsto x)) (fun N hn ↦ ?_))
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hn
  have avoid (j : ℝ × Test) {z : Colour} (hz : f x j ≠ z) :
      {t | f t j ≠ z} ∈ comap f (𝓝 (f x)) :=
    preimage_mem_comap ((isOpen_compl_singleton.preimage (continuous_apply j)).mem_nhds hz)
  by_cases h : x = 0
  · subst x
    let A := middleTest (Uᶜ ∩ Iic b) (ho.isClosed_compl.inter isClosed_Iic)
      (fun h ↦ h.1 hx) (fun h ↦ hb.not_ge h.2)
    obtain ⟨j, hj⟩ := hs A
    refine mem_of_superset (inter_mem (avoid d (z := q d) (by rw [h₀]; exact hd))
      (avoid j (z := c j) (by rw [h₀]; exact (hcp j).symm))) fun t ht ↦ hu ?_
    by_contra htu
    rcases le_total b t with hbt | htb
    · exact ht.1 (hr d t (by rw [hright]; exact hbt))
    · exact ht.2 (hm j t (by rw [hj]; exact ⟨htu, htb⟩))
  by_cases h' : x = 1
  · subst x
    let A := middleTest (Uᶜ ∩ Ici a) (ho.isClosed_compl.inter isClosed_Ici)
      (fun h ↦ ha.not_ge h.2) (fun h ↦ h.1 hx)
    obtain ⟨j, hj⟩ := hs A
    refine mem_of_superset (inter_mem (avoid d (z := p d) (by rw [h₁]; exact hd.symm))
      (avoid j (z := c j) (by rw [h₁]; exact (hcq j).symm))) fun t ht ↦ hu ?_
    by_contra htu
    rcases le_total t a with hta | hat
    · exact ht.1 (hl d t (by rw [hleft]; exact hta))
    · exact ht.2 (hm j t (by rw [hj]; exact ⟨htu, hat⟩))
  let K : Set I := Uᶜ ∪ {0, 1}
  have hk : IsClosed K := ho.isClosed_compl.union ((finite_singleton _).insert _).isClosed
  have hxk : x ∉ K := by simp [K, hx, h, h']
  let A : Test := ⟨K ∩ Iic x, K ∩ Ici x, ∅, hk.inter isClosed_Iic, hk.inter isClosed_Ici,
    isClosed_empty, ⟨Or.inr (Or.inl rfl), unitInterval.nonneg _⟩,
    ⟨Or.inr (Or.inr rfl), unitInterval.le_one _⟩, disjoint_left.mpr fun t ht ht' ↦
      hxk ((show t = x from le_antisymm ht.2 ht'.2) ▸ ht.1),
      disjoint_empty _, disjoint_empty _⟩
  obtain ⟨j, hj⟩ := hs A
  have hz := hoff j x (by rw [hj]; exact fun h ↦ hxk h.1)
    (by rw [hj]; exact fun h ↦ hxk h.1)
  refine mem_of_superset (inter_mem (avoid j hz.1) (avoid j hz.2)) fun t ht ↦ hu ?_
  by_contra htu
  rcases le_total t x with htx | hxt
  · exact ht.1 (hl j t (by rw [hj]; exact ⟨Or.inl htu, htx⟩))
  · exact ht.2 (hr j t (by rw [hj]; exact ⟨Or.inl htu, hxt⟩))

/-- Each basic open box admits an arc between any two distinct points. -/
theorem locallyArcConnected : LocallyArcConnectedSpace Space := by
  classical
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.mp hU x hx
  let V := (F : Set (ℝ × Test)).pi u
  refine ⟨V, isOpen_set_pi F.finite_toSet fun j hj ↦ (hu j hj).1,
    fun j hj ↦ (hu j hj).2, hsub, ⟨fun p q hpq ↦ ?_⟩⟩
  obtain ⟨d, hd⟩ : ∃ d, p.val d ≠ q.val d :=
    Function.ne_iff.mp fun he ↦ hpq (Subtype.ext he)
  obtain ⟨a, ha, ha'⟩ := exists_between (zero_lt_one : (0 : I) < 1)
  obtain ⟨b, hab, hb⟩ := exists_between ha'
  let A : Test := ⟨Iic a, Ici b, ∅, isClosed_Iic, isClosed_Ici, isClosed_empty,
    ha.le, hb.le, disjoint_left.mpr fun _ h h' ↦ hab.not_ge (le_trans h' h),
    disjoint_empty _, disjoint_empty _⟩
  let T (j : ℝ × Test) := if j = d then A else j.2
  have hs : Function.Surjective T := by
    intro k
    obtain ⟨r, hr⟩ := exists_ne d.1
    exact ⟨(r, k), ite_eq_right (show (r, k) ≠ d from fun h ↦ hr (congrArg Prod.fst h))⟩
  let W (j : ℝ × Test) := if j ∈ F then u j else univ
  have hw (j) : IsOpen (W j) := by
    unfold W
    split
    · exact (hu _ ‹_›).1
    · exact isOpen_univ
  have hv (y : V) (j) : y.val j ∈ W j := by
    unfold W
    split
    · exact y.property j ‹_›
    · exact mem_univ _
  choose g c hc hg hcp hcq hl hr hm hoff using
    fun j ↦ (T j).realize (hw j) (hv p j) (hv q j)
  let f (t : I) : Space := fun j ↦ g j t
  have hf : Continuous f := continuous_pi hc
  have h₀ : f 0 = p.val := funext fun j ↦ hl j 0 (T j).zero
  have h₁ : f 1 = q.val := funext fun j ↦ hr j 1 (T j).one
  have ht : T d = A := ite_eq_left rfl
  have he : IsEmbedding f := embedding hf hs hd ha hb (congrArg Test.left ht)
    (congrArg Test.right ht) h₀ h₁ hcp hcq hl hr hm hoff
  have hfV (t) : f t ∈ V := by
    intro j hj
    simpa only [W, ite_eq_left (show j ∈ F from hj)] using hg j t
  let path : Path p q := ⟨⟨fun t ↦ ⟨f t, hfV t⟩, hf.subtype_mk hfV⟩,
    Subtype.ext h₀, Subtype.ext h₁⟩
  exact ⟨path, (IsEmbedding.of_comp_iff IsEmbedding.subtypeVal).mp he⟩

/-- Each factor is Noetherian, so compact open boxes form a basis. -/
theorem prespectral : PrespectralSpace Space := prespectralSpace_pi_of_compact

/-- Any two nonempty basic open boxes meet coordinate by coordinate. -/
theorem hyperconnected : PreirreducibleSpace Space := inferInstance

/-- In each coordinate exchange the colours of the given points. -/
theorem bihomogeneous : BihomogeneousSpace Space := by
  classical
  refine ⟨fun x y ↦ ?_⟩
  let e (j : ℝ × Test) : Colour ≃ Colour := Equiv.swap (x j) (y j)
  let h (j : ℝ × Test) : Colour ≃ₜ Colour :=
    { toEquiv := e j
      continuous_toFun := CofiniteTopology.continuous_of_injective (e j).injective
      continuous_invFun := CofiniteTopology.continuous_of_injective (e j).symm.injective }
  exact ⟨Homeomorph.piCongrRight h, funext fun j ↦ Equiv.swap_apply_left (x j) (y j),
    funext fun j ↦ Equiv.swap_apply_right (x j) (y j)⟩

/-- The finite modifications of a constant function are dense, but the closure of
any countable family of them misses every other constant function. -/
theorem not_countablyTight : ¬ CountablyTightSpace Space := by
  classical
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne Colour
  let A : Set Space := {f | {j | f j ≠ a}.Finite}
  let y : Space := fun _ ↦ b
  have hc : y ∈ closure A := by
    refine mem_closure_iff.mpr fun U hU hy ↦ ?_
    obtain ⟨F, u, hu, hs⟩ := isOpen_pi_iff.mp hU _ hy
    let g : Space := fun j ↦ if j ∈ F then b else a
    refine ⟨g, hs (fun j hj ↦ ?_), F.finite_toSet.subset fun j hj ↦ ?_⟩
    · simpa only [g, ite_eq_left (show j ∈ F from hj)] using (hu j hj).2
    · exact by_contra fun hn ↦ hj (ite_eq_right hn)
  obtain ⟨D, hDA, hD, hy⟩ := h.out A y hc
  have hcnt : (⋃ f ∈ D, {j | f j ≠ a}).Countable :=
    hD.biUnion fun _ hf ↦ Set.Finite.countable (hDA hf)
  let B := middleTest ∅ isClosed_empty (notMem_empty _) (notMem_empty _)
  have : Uncountable (ℝ × Test) :=
    (show Function.Injective (fun r : ℝ ↦ (r, B)) from
      fun _ _ h ↦ (Prod.mk.inj h).1).uncountable
  refine not_countable_univ (α := ℝ × Test) (hcnt.mono fun j _ ↦ ?_)
  obtain ⟨f, hf, hfD⟩ := mem_closure_iff.mp hy _ (isOpen_compl_singleton.preimage
    (continuous_apply j)) (show y j ∈ ({a}ᶜ : Set Colour) from hab.symm)
  exact mem_biUnion hfD hf

/-- The cube fails the Fréchet–Urysohn property already by tightness. -/
theorem not_frechetUrysohn : ¬ FrechetUrysohnSpace Space :=
  fun _ ↦ not_countablyTight CompactHausdorff.sequential_countablyTight

end TopologyByExample.CofiniteCube
