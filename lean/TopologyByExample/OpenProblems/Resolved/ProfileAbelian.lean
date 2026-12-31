/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import Mathlib.Tactic
import Mathlib.Topology.ContinuousMap.Compact
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.CompactAbelian.PeterWeyl
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import all TopologyByExample.Theorems.TinyBundle037

/-!
# Periodic abelian homeomorphisms on compacta with finitely many orbits

Start with the clopen region of dense orbits from the AbelianOrbit argument for
Deklan Webster's TBE-OP-6083 and TBE-OP-6085. This region must be connected. Any nonidentity
element preserving a proper clopen subset could be localized to give a nonidentity element
fixing a point. Thus each finite cyclic orbit of a nonidentity element meets every nonempty
clopen set, which leaves only finitely many clopen sets.

Weak mixing would give arbitrarily large families of points in different orbits. We construct
a countable semigroup of motions while shrinking a finite family of open sets, then pass to a
minimal closed invariant subspace for this semigroup. This avoids a separability assumption.

Failure of weak mixing gives a nonconstant continuous invariant pseudometric by averaging
the intersections of sections of an invariant open set. The metric image is a compact
connected abelian group covered by finitely many translates of a periodic subgroup, contrary
to separation by characters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Function Filter
open TopologyByExample.HomeoGroups TopologyByExample.HomeoGroups.AbelianOrbit

namespace TopologyByExample.OpenProblems.Resolved.ProfileAbelian
noncomputable section

variable {X : Type} [TopologicalSpace X]

/-! ### Invariant averages and approximation from within -/

structure Mean (X : Type) [TopologicalSpace X] where
  val : Set X → ℝ
  nonneg : ∀ S, 0 ≤ val S
  empty : val ∅ = 0
  full : val univ = 1
  mono : Monotone val
  union : ∀ A B, val (A ∪ B) + val (A ∩ B) = val A + val B
  inv : ∀ (g : X ≃ₜ X) S, val (g ⁻¹' S) = val S

theorem mean [AbelianHomeomorphismGroup X] [TorsionHomeomorphismGroup X] (x : X) :
    Nonempty (Mean X) := by
  classical
  let G := X ≃ₜ X
  let H (s : Finset G) := Subgroup.closure (s : Set G)
  let ft (s : Finset G) : Fintype (H s) := by
    have : Finite (H s) := finite_generated s
    exact Fintype.ofFinite _
  let m (s : Finset G) (A : Set X) :=
    (∑ g : H s, if g.val x ∈ A then (1 : ℝ) else 0) / (Fintype.card (H s) : ℝ)
  have m0 (s : Finset G) (A : Set X) : 0 ≤ m s A := by unfold m; positivity
  have mm (s : Finset G) {A B : Set X} (h : A ⊆ B) : m s A ≤ m s B := by
    apply div_le_div_of_nonneg_right _ (by positivity)
    refine Finset.sum_le_sum fun g _ ↦ ?_
    split
    · next he => rw [ite_eq_left (h he)]
    · split <;> norm_num
  have m1 (s : Finset G) : m s univ = 1 := by
    simp [m, (Fintype.card_pos (α := H s)).ne']
  have mu (s : Finset G) (A B : Set X) :
      m s (A ∪ B) + m s (A ∩ B) = m s A + m s B := by
    unfold m
    rw [← add_div, ← add_div, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    congr 1
    refine Finset.sum_congr rfl fun g _ ↦ ?_
    by_cases ha : g.val x ∈ A <;> by_cases hb : g.val x ∈ B <;> simp [ha, hb]
  let u := Ultrafilter.of (atTop : Filter (Finset G))
  have h (A : Set X) : ∃ v : ℝ, Tendsto (fun s ↦ m s A) (u : Filter (Finset G)) (𝓝 v) := by
    obtain ⟨v, -, hv⟩ := (isCompact_Icc (a := (0 : ℝ)) (b := 1)).ultrafilter_le_nhds'
      (Ultrafilter.map (fun s ↦ m s A) u) (show ∀ᶠ s in (u : Filter (Finset G)),
      m s A ∈ Icc (0 : ℝ) 1 from Eventually.of_forall fun s ↦
        ⟨m0 _ _, (mm s (subset_univ _)).trans_eq (m1 s)⟩)
    exact ⟨v, hv⟩
  choose v hv using h
  refine ⟨v, fun A ↦ ge_of_tendsto (hv A) (Eventually.of_forall fun s ↦ m0 s A),
    tendsto_nhds_unique (hv ∅) (by simp [m]),
    tendsto_nhds_unique (hv univ) (by simp [m1]), ?_, ?_, ?_⟩
  · intro A B he
    exact le_of_tendsto_of_tendsto (hv A) (hv B) (Eventually.of_forall fun s ↦ mm s he)
  · intro A B
    exact tendsto_nhds_unique ((hv _).add (hv _))
      (((hv A).add (hv B)).congr' (Eventually.of_forall fun s ↦ (mu s A B).symm))
  · intro g A
    refine tendsto_nhds_unique (hv _) ((hv A).congr' ?_)
    apply Eventually.filter_mono (Ultrafilter.of_le atTop)
    filter_upwards [eventually_ge_atTop ({g} : Finset G)] with s hs
    let u : H s := ⟨g, Subgroup.subset_closure (hs (Finset.mem_singleton_self _))⟩
    exact congrArg (· / (Fintype.card (H s) : ℝ))
      (Equiv.sum_comp (Equiv.mulLeft u) (fun k : H s ↦ if k.val x ∈ A then (1 : ℝ) else 0)).symm

def Minimal (X : Type) [TopologicalSpace X] : Prop :=
  ∀ y : X, DenseRange fun g : X ≃ₜ X ↦ g y

variable [CompactSpace X] [T2Space X] (hm : Minimal X)

omit [T2Space X] in
include hm in
theorem Mean.pos (m : Mean X) {U : Set X} (ho : IsOpen U) (hu : U.Nonempty) :
    0 < m.val U := by
  classical
  by_contra! hn
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover
    (fun g : X ≃ₜ X ↦ g ⁻¹' U) (fun g ↦ ho.preimage g.continuous) (by
      intro x _
      obtain ⟨_, h, g, rfl⟩ := mem_closure_iff.1 (hm x hu.some) U ho hu.some_mem
      exact mem_iUnion.2 ⟨g, h⟩)
  have hf (t : Finset (X ≃ₜ X)) : m.val (⋃ g ∈ t, g ⁻¹' U) ≤ 0 := by
    induction t using Finset.induction_on with
    | empty => simp [m.empty]
    | @insert g t _ ih =>
      rw [Finset.set_biUnion_insert]
      linarith [m.union (g ⁻¹' U) (⋃ g ∈ t, g ⁻¹' U), m.inv g U,
        m.nonneg (g ⁻¹' U ∩ (⋃ g ∈ t, g ⁻¹' U))]
  exact one_pos.not_ge (m.full ▸ (m.mono hs).trans (hf s))

namespace Mean
variable (m : Mean X)

def vol (A : Set X) : ℝ := sSup (m.val '' {K | IsClosed K ∧ K ⊆ A})

omit [CompactSpace X] [T2Space X] in
theorem lower {A K : Set X} (hk : IsClosed K) (hs : K ⊆ A) : m.val K ≤ m.vol A :=
  le_csSup ⟨1, by rintro _ ⟨L, -, rfl⟩; exact (m.mono (subset_univ _)).trans_eq m.full⟩
    (mem_image_of_mem _ ⟨hk, hs⟩)

omit [CompactSpace X] [T2Space X] in
theorem upper {A : Set X} {c : ℝ} (h : ∀ K, IsClosed K → K ⊆ A → m.val K ≤ c) :
    m.vol A ≤ c := by
  refine csSup_le ⟨_, ∅, ⟨isClosed_empty, empty_subset _⟩, rfl⟩ ?_
  rintro _ ⟨K, ⟨hk, hs⟩, rfl⟩
  exact h K hk hs

omit [CompactSpace X] [T2Space X] in
theorem vol_mono : Monotone m.vol :=
  fun _ _ h ↦ m.upper fun _ hk hs ↦ m.lower hk (hs.trans h)

omit [CompactSpace X] [T2Space X] in
theorem vol_inv (g : X ≃ₜ X) (A : Set X) : m.vol (g ⁻¹' A) = m.vol A := by
  apply le_antisymm
  · refine m.upper fun K hk hs ↦ ?_
    rw [← m.inv g.symm, ← g.image_eq_preimage_symm]
    exact m.lower (g.isClosedMap _ hk) (image_subset_iff.2 hs)
  · refine m.upper fun K hk hs ↦ ?_
    rw [← m.inv g]
    exact m.lower (hk.preimage g.continuous) (preimage_mono hs)

omit [CompactSpace X] [T2Space X] in
theorem vol_inter (A B C : Set X) :
    m.vol (A ∩ B) + m.vol (B ∩ C) ≤ m.vol B + m.vol (A ∩ C) := by
  refine (le_sub_iff_add_le).1 (m.upper fun K hk hs ↦ ?_)
  rw [le_sub_iff_add_le, add_comm, ← le_sub_iff_add_le]
  refine m.upper fun L hl ht ↦ ?_
  have h₁ := m.lower (hk.union hl) (union_subset (hs.trans inter_subset_right)
    (ht.trans inter_subset_left))
  have h₂ := m.lower (hk.inter hl) (inter_subset_inter (hs.trans inter_subset_left)
    (ht.trans inter_subset_right))
  linarith [m.union K L]

theorem thick {A : Set X} (ho : IsOpen A) (ha : A.Nonempty) (hm : Minimal X) :
    0 < m.vol A := by
  obtain ⟨x, hx⟩ := ha
  obtain ⟨V, hv, hv', h⟩ := exists_open_between_and_isCompact_closure
    (isCompact_singleton (x := x)) ho (singleton_subset_iff.2 hx)
  exact (m.pos hm hv ⟨x, hv' rfl⟩).trans_le
    ((m.mono subset_closure).trans (m.lower isClosed_closure h.1))

end Mean

/-! ### From an invariant open relation to a pseudometric -/

structure Gap (X : Type) [TopologicalSpace X] where
  rel : Set (X × X)
  op : IsOpen rel
  inv : ∀ g : X ≃ₜ X, ∀ x y, (x, y) ∈ rel ↔ (g x, g y) ∈ rel
  hit : rel.Nonempty
  miss : ¬ Dense rel

namespace Gap

def sec (R : Gap X) (x : X) := {y | (x, y) ∈ R.rel}

variable (R : Gap X) (m : Mean X)

omit [T2Space X] in
theorem near {x : X} {K : Set X} (hk : IsClosed K) (hs : K ⊆ R.sec x) :
    ∀ᶠ y in 𝓝 x, K ⊆ R.sec y := by
  obtain ⟨U, V, hu, -, hx, hv, h⟩ := generalized_tube_lemma (isCompact_singleton (x := x))
    hk.isCompact R.op (by rintro ⟨a, b⟩ ⟨rfl, hb⟩; exact hs hb)
  filter_upwards [hu.mem_nhds (hx rfl)] with y hy z hz
  exact h (show (y, z) ∈ U ×ˢ V from ⟨hy, hv hz⟩)

omit [CompactSpace X] [T2Space X] in
theorem sec_inv (g : X ≃ₜ X) (x : X) : g ⁻¹' R.sec (g x) = R.sec x :=
  Set.ext fun y ↦ (R.inv g x y).symm

omit [T2Space X] in
include hm in
theorem same (x y : X) : m.vol (R.sec x) ≤ m.vol (R.sec y) := by
  refine m.upper fun K hk hs ↦ ?_
  obtain ⟨_, hg, ⟨g, rfl⟩⟩ := mem_closure_iff_nhds.1 (hm y x) _ (R.near hk hs)
  rw [← R.sec_inv g y, m.vol_inv]
  exact m.lower hk hg

end Gap

structure Factor (X : Type) [TopologicalSpace X] where
  d : X → X → ℝ
  zero : ∀ x, d x x = 0
  symm : ∀ x y, d x y = d y x
  tri : ∀ x y z, d x z ≤ d x y + d y z
  inv : ∀ (g : X ≃ₜ X) x y, d (g x) (g y) = d x y
  small : ∀ x ε, 0 < ε → ∀ᶠ y in 𝓝 x, d x y < ε
  nonzero : ∃ x y, d x y ≠ 0

include hm in
theorem factor (m : Mean X) (R : Gap X) : Nonempty (Factor X) := by
  let d (x y : X) := m.vol (R.sec x) - m.vol (R.sec x ∩ R.sec y)
  refine ⟨d, fun x ↦ by simp [d], ?_, ?_, ?_, ?_, ?_⟩
  · intro x y
    unfold d
    rw [inter_comm, (R.same hm m x y).antisymm (R.same hm m y x)]
  · intro x y z
    unfold d
    linarith [m.vol_inter (R.sec x) (R.sec y) (R.sec z)]
  · intro g x y
    unfold d
    rw [← m.vol_inv g (R.sec (g x)), ← m.vol_inv g (R.sec (g x) ∩ R.sec (g y)),
      preimage_inter, R.sec_inv, R.sec_inv]
  · intro x ε he
    have h : ∃ K, IsClosed K ∧ K ⊆ R.sec x ∧ m.vol (R.sec x) - ε < m.val K := by
      by_contra! h
      exact (sub_lt_self _ he).not_ge (m.upper h)
    obtain ⟨K, hk, hs, ht⟩ := h
    filter_upwards [R.near hk hs] with y hy
    unfold d
    linarith [m.lower hk (subset_inter hs hy)]
  · obtain ⟨⟨x, z⟩, hx⟩ := R.hit
    obtain ⟨⟨y, w⟩, hy⟩ := not_forall.mp R.miss
    have ho : IsOpen (R.sec x) := R.op.preimage (continuous_const.prodMk continuous_id)
    obtain ⟨_, h, g, rfl⟩ := mem_closure_iff.1 (hm w z) _ ho hx
    let U := R.sec x ∩ {u | (g y, u) ∉ closure R.rel}
    have hU : IsOpen U := ho.inter (isClosed_closure.isOpen_compl.preimage
      (continuous_const.prodMk continuous_id))
    have hne : U.Nonempty := by
      refine ⟨g w, h, ?_⟩
      have h1 : MapsTo (fun a : X × X ↦ (g.symm a.1, g.symm a.2)) R.rel R.rel :=
        fun a ha ↦ (R.inv _ _ _).1 ha
      intro hc
      have hh := h1.closure ((g.symm.continuous.comp continuous_fst).prodMk
        (g.symm.continuous.comp continuous_snd)) hc
      exact hy (by simpa using hh)
    have hp := m.thick hU hne hm
    have hh : m.vol (R.sec x ∩ R.sec (g y)) ≤ m.vol (R.sec x) - m.vol U := by
      refine m.upper fun K hk hs ↦ (le_sub_iff_add_le).2 ?_
      rw [add_comm, ← le_sub_iff_add_le]
      refine m.upper fun L hl ht ↦ ?_
      have h1 := m.lower (hl.union hk) (union_subset (ht.trans inter_subset_left)
        (hs.trans inter_subset_left))
      have he : L ∩ K = ∅ := eq_empty_of_forall_notMem fun t h ↦
        (ht h.1).2 (subset_closure (hs h.2).2)
      have h2 := m.union L K
      rw [he, m.empty] at h2
      linarith
    exact ⟨x, g y, by unfold d; linarith⟩

namespace Factor

variable (f : Factor X)

omit [CompactSpace X] [T2Space X] in
theorem bound (x y : X) : 0 ≤ f.d x y := by
  have h := f.tri x y x
  rw [f.zero, f.symm y] at h
  linarith

omit [CompactSpace X] [T2Space X] in
theorem diff (x y z : X) : dist (f.d x z) (f.d y z) ≤ f.d x y := by
  rw [Real.dist_eq, abs_le]
  constructor <;> linarith [f.tri x y z, f.tri y x z, f.symm x y]

def π (x : X) : C(X, ℝ) where
  toFun := f.d x
  continuous_toFun := continuous_iff_continuousAt.2 fun y ↦ Metric.tendsto_nhds.2 fun ε he ↦ by
    filter_upwards [f.small y _ he] with z hz
    rw [f.symm x z, f.symm x y, dist_comm]
    exact (f.diff y z x).trans_lt hz

omit [T2Space X] in
theorem distance (x y : X) : dist (f.π x) (f.π y) = f.d x y := by
  have : Nonempty X := ⟨x⟩
  refine le_antisymm (ContinuousMap.dist_le_iff_of_nonempty.2 (f.diff x y)) ?_
  have h := ContinuousMap.dist_apply_le_dist (f := f.π x) (g := f.π y) y
  change dist (f.d x y) (f.d y y) ≤ _ at h
  rwa [f.zero, Real.dist_eq, sub_zero, abs_of_nonneg (f.bound x y)] at h

omit [T2Space X] in
theorem cont : Continuous f.π :=
  continuous_iff_continuousAt.2 fun y ↦ Metric.tendsto_nhds.2 fun ε he ↦
    (f.small y _ he).mono fun z hz ↦ by rwa [dist_comm, f.distance]

end Factor

/-! ### The compact group carried by the metric image -/

section Completion

variable {G Y : Type} [CommGroup G] [MetricSpace Y] [CompactSpace Y]
  (e : G → Y) (he : DenseRange e)
  (hiso : ∀ a b c : G, dist (e (a * b)) (e (a * c)) = dist (e b) (e c))

include he hiso in
theorem complete_product :
    ∃ p : Y → Y → Y, Continuous (uncurry p) ∧ ∀ a b, p (e a) (e b) = e (a * b) := by
  let t (z : G × G) := ((e z.1, e z.2), e (z.1 * z.2))
  let C := closure (range t)
  have hc : IsClosed C := isClosed_closure
  have total (x y : Y) : ∃ z, ((x, y), z) ∈ C := by
    have h1 : (x, y) ∈ Prod.fst '' C := by
      refine closure_minimal ?_ (isClosedMap_fst_of_compactSpace _ hc) ((he.prodMap he) (x, y))
      rintro _ ⟨a, rfl⟩
      exact ⟨_, subset_closure (mem_range_self (f := t) a), rfl⟩
    obtain ⟨⟨a, z⟩, hz, ha⟩ := h1
    change a = (x, y) at ha
    exact ⟨z, ha ▸ hz⟩
  have lip (u v : (Y × Y) × Y) (hu : u ∈ C) (hv : v ∈ C) :
      dist u.2 v.2 ≤ dist u.1.1 v.1.1 + dist u.1.2 v.1.2 := by
    let D := {q : ((Y × Y) × Y) × ((Y × Y) × Y) |
      dist q.1.2 q.2.2 ≤ dist q.1.1.1 q.2.1.1 + dist q.1.1.2 q.2.1.2}
    have hd : IsClosed D := isClosed_le (by fun_prop) (by fun_prop)
    have hsub : range t ×ˢ range t ⊆ D := by
      rintro ⟨u, v⟩ ⟨⟨⟨a, b⟩, rfl⟩, ⟨⟨c, d⟩, rfl⟩⟩
      change dist (e (a * b)) (e (c * d)) ≤ dist (e a) (e c) + dist (e b) (e d)
      refine (dist_triangle _ (e (c * b)) _).trans ?_
      rw [hiso c b d, mul_comm a b, mul_comm c b, hiso b]
    have h : (u, v) ∈ closure (range t ×ˢ range t) := by
      rw [closure_prod_eq]
      exact ⟨hu, hv⟩
    exact closure_minimal hsub hd h
  choose p hp using total
  have agree (x y z : Y) (hz : ((x, y), z) ∈ C) : p x y = z :=
    dist_le_zero.1 (by simpa using lip _ _ (hp x y) hz)
  refine ⟨p, continuous_iff_isClosed_graph.2 ?_, fun a b ↦
    agree _ _ _ (subset_closure (mem_range_self (f := t) (a, b)))⟩
  suffices (uncurry p).graph = C by rwa [this]
  ext ⟨⟨x, y⟩, z⟩
  constructor
  · rintro rfl; exact hp _ _
  · exact fun h ↦ agree _ _ _ h

include he hiso in
theorem complete_group :
    ∃ (_ : CommGroup Y) (_ : IsTopologicalGroup Y), ∀ a b, e (a * b) = e a * e b := by
  obtain ⟨p, hp, pe⟩ := complete_product e he hiso
  have hc : Continuous fun z : Y × Y ↦ p z.1 z.2 := hp
  have comm (x y : Y) : p x y = p y x := by
    refine he.induction_on₂ ?_ ?_ x y
    · exact isClosed_eq hc (hc.comp (continuous_snd.prodMk continuous_fst))
    · intro a b; rw [pe, pe, mul_comm]
  have assoc (x y z : Y) : p (p x y) z = p x (p y z) := by
    refine he.induction_on₃ ?_ ?_ x y z
    · exact isClosed_eq (hc.comp ((hc.comp (continuous_fst.prodMk
        (continuous_fst.comp continuous_snd))).prodMk (continuous_snd.comp continuous_snd)))
        (hc.comp (continuous_fst.prodMk (hc.comp continuous_snd)))
    · intro a b c; rw [pe, pe, pe, pe, mul_assoc]
  have unit (x : Y) : p (e 1) x = x := by
    refine he.induction_on x (isClosed_eq (hc.comp (continuous_const.prodMk continuous_id))
      continuous_id) ?_
    intro a; rw [pe, one_mul]
  have inv (x : Y) : ∃ y, p y x = e 1 := by
    have h : x ∈ Prod.snd '' {z : Y × Y | p z.1 z.2 = e 1} := by
      refine closure_minimal ?_ (isClosedMap_snd_of_compactSpace _
        (isClosed_eq hc continuous_const)) (he x)
      rintro _ ⟨a, rfl⟩
      exact ⟨(e a⁻¹, e a), show p (e a⁻¹) (e a) = e 1 by rw [pe, inv_mul_cancel], rfl⟩
    obtain ⟨⟨y, z⟩, hy, hz⟩ := h
    change z = x at hz
    exact ⟨y, hz ▸ hy⟩
  choose i hi using inv
  let group : CommGroup Y := {
    mul := p
    one := e 1
    inv := i
    mul_assoc := assoc
    mul_comm := comm
    one_mul := unit
    mul_one := fun x ↦ (comm _ _).trans (unit x)
    inv_mul_cancel := hi }
  have hm : ContinuousMul Y := ⟨hc⟩
  have hinv : ContinuousInv Y := by
    refine ⟨continuous_iff_isClosed_graph.2 ?_⟩
    have hg : (fun x : Y ↦ x⁻¹).graph = {z : Y × Y | z.1 * z.2 = 1} := by
      ext ⟨x, y⟩
      exact inv_eq_iff_mul_eq_one
    rw [hg]
    exact isClosed_eq continuous_mul continuous_const
  exact ⟨group, ⟨⟩, fun a b ↦ (pe a b).symm⟩

end Completion

open TopologyByExample.OpenProblems.Solutions.CompactAbelian

variable [AbelianHomeomorphismGroup X] [TorsionHomeomorphismGroup X]
  [FinitelyManyOrbitsSpace X]

omit [T2Space X] in
include hm in
theorem no_factor [PreconnectedSpace X] (f : Factor X) : False := by
  classical
  let Y := range f.π
  let π : X → Y := rangeFactorization f.π
  have hc : Continuous π := f.cont.rangeFactorization
  have hs : Surjective π := rangeFactorization_surjective
  have hy : CompactSpace Y := isCompact_iff_compactSpace.1 (isCompact_range f.cont)
  have hp : PreconnectedSpace Y := isPreconnected_iff_preconnectedSpace.1
    (isPreconnected_range f.cont)
  let : CommGroup (X ≃ₜ X) :=
    { (inferInstance : Group (X ≃ₜ X)) with
      mul_comm := fun g h ↦ AbelianHomeomorphismGroup.out h g }
  obtain ⟨x, y, hne⟩ := f.nonzero
  let e (g : X ≃ₜ X) := π (g x)
  have hd : DenseRange e := hs.denseRange.comp (hm x) hc
  have hi (a b c : X ≃ₜ X) : dist (e (a * b)) (e (a * c)) = dist (e b) (e c) := by
    change dist (f.π (a (b x))) (f.π (a (c x))) = dist (f.π (b x)) (f.π (c x))
    rw [f.distance, f.distance, f.inv]
  obtain ⟨group, top, hmul⟩ := complete_group e hd hi
  let φ : (X ≃ₜ X) →* Y := .mk' e hmul
  have act (g : X ≃ₜ X) (z : X) : π (g z) = φ g * π z := by
    refine (hm x).induction_on z (isClosed_eq (hc.comp g.continuous)
      (continuous_const.mul hc)) fun h ↦ ?_
    exact hmul g h
  have hy1 : π y ≠ 1 := by
    have hx1 : π x = 1 := φ.map_one
    intro he
    apply hne
    have hh : f.π x = f.π y := congrArg Subtype.val (hx1.trans he.symm)
    rw [← f.distance, hh, dist_self]
  obtain ⟨χ, hχ⟩ := charsSeparate_of_compact Y _ hy1
  let w (z : Y) := (χ z : ℂ)
  have hw : Continuous w := continuous_subtypeVal.comp χ.continuous
  have hcnt : (range fun g : X ≃ₜ X ↦ w (φ g)).Countable := by
    let R (n : ℕ) := Polynomial.nthRootsFinset n (1 : ℂ)
    refine (countable_iUnion fun n ↦ (R n).countable_toSet).mono ?_
    rintro _ ⟨g, rfl⟩
    obtain ⟨n, hn, he⟩ := TorsionHomeomorphismGroup.out g
    have hg : g ^ n = 1 := by
      have h (m : ℕ) (z : X) : (g ^ m) z = (g : X → X)^[m] z := by
        induction m with
        | zero => rfl
        | succ m ih => rw [pow_succ', Homeomorph.mul_apply, ih, iterate_succ_apply']
      exact Homeomorph.ext fun z ↦ (h n z).trans (congrFun he z)
    refine mem_iUnion.2 ⟨n, (Polynomial.mem_nthRootsFinset hn _).2 ?_⟩
    simp [w, ← Circle.coe_pow, ← map_pow, hg]
  obtain ⟨S, hS, hcov⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  have hc' : (range w).Countable := by
    refine (hS.countable.biUnion fun s _ ↦ hcnt.image (fun z ↦ z * w (π s))).mono ?_
    rintro _ ⟨v, rfl⟩
    obtain ⟨z, rfl⟩ := hs v
    obtain ⟨s, hs', g, rfl⟩ := hcov z
    refine mem_biUnion hs' ⟨w (φ g), mem_range_self g, ?_⟩
    simp [w, act]
  have h1 := hc'.isTotallyDisconnected _ subset_rfl (isPreconnected_range hw)
    (mem_range_self (π y)) (mem_range_self 1)
  exact hχ (Circle.ext (h1.trans (show w 1 = 1 by simp [w])))

end
noncomputable section

variable {X : Type} [TopologicalSpace X] (hm : Minimal X)

/-! ### Weak mixing forces arbitrarily many orbits -/

def Meeting (A B : Set X) (f : X ≃ₜ X) : Prop := ∃ x ∈ A, f x ∈ B

def Mixing (X : Type) [TopologicalSpace X] : Prop :=
  ∀ A B C D : Set X, IsOpen A → IsOpen B → IsOpen C → IsOpen D →
    A.Nonempty → B.Nonempty → C.Nonempty → D.Nonempty →
    ∃ f : X ≃ₜ X, Meeting A B f ∧ Meeting C D f

theorem gap_of_failure (h : ¬ Mixing X) : Nonempty (Gap X) := by
  unfold Mixing at h
  push Not at h
  obtain ⟨A, B, C, D, ha, hb, hc, hd, ⟨a, ha'⟩, ⟨b, hb'⟩, ⟨c, hc'⟩, ⟨d, hd'⟩, h⟩ := h
  let R := ⋃ g : X ≃ₜ X, (g ⁻¹' A) ×ˢ (g ⁻¹' C)
  have move (g : X ≃ₜ X) (x y : X) (he : (x, y) ∈ R) : (g x, g y) ∈ R := by
    obtain ⟨k, hx, hy⟩ := mem_iUnion.1 he
    exact mem_iUnion.2 ⟨g.symm.trans k, by simpa using hx, by simpa using hy⟩
  refine ⟨R, isOpen_iUnion fun g ↦ (ha.preimage g.continuous).prod (hc.preimage g.continuous),
    fun g x y ↦ ⟨move g x y, fun e ↦ by simpa using move g.symm _ _ e⟩,
    ⟨(a, c), mem_iUnion.2 ⟨Homeomorph.refl X, ha', hc'⟩⟩, ?_⟩
  intro hR
  obtain ⟨⟨x, y⟩, ⟨hx, hy⟩, he⟩ := mem_closure_iff.1 (hR (b, d)) _ (hb.prod hd) ⟨hb', hd'⟩
  obtain ⟨g, hx', hy'⟩ := mem_iUnion.1 he
  exact h g.symm ⟨g x, hx', by simpa using hx⟩ ⟨g y, hy', by simpa using hy⟩

theorem commute [AbelianHomeomorphismGroup X] (g k : X ≃ₜ X) (x : X) :
    g (k x) = k (g x) := DFunLike.congr_fun (AbelianHomeomorphismGroup.out k g) x

include hm in
theorem multi [AbelianHomeomorphismGroup X] (mix : Mixing X)
    {I : Type} [Finite I] (W : I → Set X) (hw : ∀ i, IsOpen (W i)) (hn : ∀ i, (W i).Nonempty)
    {V : Set X} (hv : IsOpen V) (hne : V.Nonempty) :
    ∃ f : X ≃ₜ X, ∀ i, Meeting (W i) V f := by
  classical
  have main (s : Finset I) : ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ A.Nonempty ∧ B.Nonempty ∧
      ∀ f, Meeting A B f → ∀ i ∈ s, Meeting (W i) V f := by
    induction s using Finset.induction_on with
    | empty => exact ⟨V, V, hv, hv, hne, hne, by simp⟩
    | @insert i s _ ih =>
      obtain ⟨A, B, ha, hb, ha', hb', ht⟩ := ih
      obtain ⟨g, ⟨x, hx, hx'⟩, y, hy, hy'⟩ :=
        mix A (W i) B V ha (hw i) hb hv ha' (hn i) hb' hne
      refine ⟨A ∩ g ⁻¹' W i, B ∩ g ⁻¹' V, ha.inter ((hw _).preimage g.continuous),
        hb.inter (hv.preimage g.continuous), ⟨x, hx, hx'⟩, ⟨y, hy, hy'⟩, ?_⟩
      rintro f ⟨z, ⟨hz, hz'⟩, hf, hf'⟩ j hj
      rcases Finset.mem_insert.1 hj with rfl | hj
      · exact ⟨g z, hz', (commute f g z).symm ▸ (show g (f z) ∈ V from hf')⟩
      exact ht f ⟨z, hz, hf⟩ j hj
  let := Fintype.ofFinite I
  obtain ⟨A, B, -, hb, ⟨x, hx⟩, ⟨y, hy⟩, ht⟩ := main Finset.univ
  obtain ⟨_, h, f, rfl⟩ := mem_closure_iff.1 (hm x y) _ hb hy
  exact ⟨f, fun i ↦ ht f ⟨x, hx, h⟩ i (Finset.mem_univ i)⟩

theorem minimal_piece [CompactSpace X] [Nonempty X] (S : Set (X ≃ₜ X)) (h1 : 1 ∈ S)
    (hcomp : ∀ f ∈ S, ∀ g ∈ S, f * g ∈ S) :
    ∃ Z : Set X, IsClosed Z ∧ Z.Nonempty ∧ (∀ f ∈ S, MapsTo f Z Z) ∧
      ∀ x ∈ Z, Z ⊆ closure ((fun f : X ≃ₜ X ↦ f x) '' S) := by
  let A := {Z : Set X | IsClosed Z ∧ Z.Nonempty ∧ ∀ f ∈ S, MapsTo f Z Z}
  have chain (c : Set (Set X)) (hc : c ⊆ A) (hd : IsChain (· ⊆ ·) c) (hn : c.Nonempty) :
      ∃ W ∈ A, ∀ s ∈ c, W ⊆ s := by
    have : Nonempty c := hn.to_subtype
    have hdir : DirectedOn (· ⊇ ·) c := by
      intro U hu V hv
      rcases hd.total hu hv with h | h
      · exact ⟨U, hu, subset_rfl, h⟩
      · exact ⟨V, hv, h, subset_rfl⟩
    have he := IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed hdir
      (fun _ h ↦ (hc h).2.1) (fun _ h ↦ (hc h).1.isCompact) (fun _ h ↦ (hc h).1)
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun _ h ↦ (hc h).1, he, ?_⟩, fun _ h ↦ sInter_subset_of_mem h⟩
    exact fun f hf _ hx ↦ mem_sInter.2 fun U hu ↦ (hc hu).2.2 f hf (mem_sInter.1 hx U hu)
  obtain ⟨Z, -, hZ, hmin⟩ := zorn_superset_nonempty A chain univ
    ⟨isClosed_univ, univ_nonempty, fun _ _ _ _ ↦ mem_univ _⟩
  refine ⟨Z, hZ.1, hZ.2.1, hZ.2.2, fun x hx ↦ hmin ⟨isClosed_closure,
    ⟨x, subset_closure ⟨1, h1, rfl⟩⟩, ?_⟩ (closure_minimal ?_ hZ.1)⟩
  · intro f hf
    refine MapsTo.closure ?_ f.continuous
    rintro _ ⟨g, hg, rfl⟩
    exact ⟨f * g, hcomp f hf g hg, rfl⟩
  · rintro _ ⟨g, hg, rfl⟩
    exact hZ.2.2 g hg hx

variable {I : Type} [Finite I]

theorem avoid (U : I → Set X) (ho : ∀ i, IsOpen (U i))
    (hd : Pairwise fun i j ↦ Disjoint (U i) (U j)) [Nonempty X]
    (F : Set (X ≃ₜ X)) (hf : F.Finite) :
    ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ ∀ g ∈ F, ∀ i j, i ≠ j →
      ∀ x ∈ V, ∀ y ∈ V, g x ∈ U i → g y ∉ U j := by
  classical
  have step (S : Set (I × (X ≃ₜ X))) (hs : S.Finite) : ∃ V : Set X,
      IsOpen V ∧ V.Nonempty ∧ ∀ a ∈ S, V ⊆ a.2 ⁻¹' U a.1 ∨ Disjoint V (a.2 ⁻¹' U a.1) := by
    induction S, hs using Set.Finite.induction_on with
    | empty => exact ⟨univ, isOpen_univ, univ_nonempty, by simp⟩
    | @insert a S _ _ ih =>
      obtain ⟨V, hv, hn, ht⟩ := ih
      let B := a.2 ⁻¹' U a.1
      by_cases he : Disjoint V B
      · exact ⟨V, hv, hn, forall_mem_insert.2 ⟨.inr he, ht⟩⟩
      refine ⟨V ∩ B, hv.inter ((ho _).preimage a.2.continuous),
        not_disjoint_iff_nonempty_inter.1 he, forall_mem_insert.2 ⟨.inl inter_subset_right, ?_⟩⟩
      intro b hb
      exact (ht b hb).imp (inter_subset_left.trans ·) (Disjoint.mono_left inter_subset_left)
  obtain ⟨V, hv, hn, ht⟩ := step _ ((finite_univ : (univ : Set I).Finite).prod hf)
  refine ⟨V, hv, hn, fun g hg i j hij x hx y hy ho' hy' ↦ ?_⟩
  rcases ht (i, g) ⟨mem_univ _, hg⟩ with h | h
  · exact disjoint_left.1 (hd hij) (h hy) hy'
  exact disjoint_left.1 h hx ho'

/-- The open sets where the points are sought, and the homeomorphisms already selected. -/
structure Stage (X I : Type) [TopologicalSpace X] where
  W : I → Set X
  op : ∀ i, IsOpen (W i)
  hit : ∀ i, (W i).Nonempty
  F : Set (X ≃ₜ X)
  fin : F.Finite

variable [CompactSpace X] [T2Space X] [AbelianHomeomorphismGroup X]

include hm in
theorem steps [Nonempty X] (mix : Mixing X) (U : I → Set X)
    (ho : ∀ i, IsOpen (U i)) (hd : Pairwise fun i j ↦ Disjoint (U i) (U j)) (a : Stage X I) :
    ∃ (b : Stage X I) (f : X ≃ₜ X), a.F ⊆ b.F ∧ f ∈ b.F ∧
      (∀ g ∈ a.F, ∀ k ∈ a.F, g * k ∈ b.F) ∧
      (∀ i, closure (b.W i) ⊆ a.W i) ∧ (∀ i x, ∃ k ∈ b.F, k x ∈ b.W i) ∧
      ∀ g ∈ a.F, ∀ i j, i ≠ j → ∀ x ∈ b.W i, ∀ y ∈ b.W j, g (f x) ∈ U i → g (f y) ∉ U j := by
  obtain ⟨V, hv, hn, ht⟩ := avoid U ho hd a.F a.fin
  obtain ⟨f, hf⟩ := multi hm mix a.W a.op a.hit hv hn
  have W (i : I) : ∃ W, IsOpen W ∧ W.Nonempty ∧ closure W ⊆ a.W i ∩ f ⁻¹' V := by
    obtain ⟨x, hx, hx'⟩ := hf i
    obtain ⟨W, hw, hi, hs, -⟩ := exists_open_between_and_isCompact_closure
      (isCompact_singleton (x := x)) ((a.op i).inter (hv.preimage f.continuous))
        (singleton_subset_iff.2 ⟨hx, hx'⟩)
    exact ⟨W, hw, ⟨x, hi rfl⟩, hs⟩
  choose w hw hn' hs using W
  have cover (i : I) : ∃ K : Finset (X ≃ₜ X), ∀ x, ∃ k ∈ K, k x ∈ w i := by
    obtain ⟨K, hk⟩ := isCompact_univ.elim_finite_subcover (fun g : X ≃ₜ X ↦ g ⁻¹' w i)
      (fun g ↦ (hw i).preimage g.continuous) (by
        intro x _
        obtain ⟨_, hx, g, rfl⟩ := mem_closure_iff.1 (hm x (hn' i).some) _ (hw i) (hn' i).some_mem
        exact mem_iUnion.2 ⟨g, hx⟩)
    refine ⟨K, fun x ↦ ?_⟩
    obtain ⟨k, h₁, h₂⟩ := mem_iUnion₂.1 (hk (mem_univ x))
    exact ⟨k, h₁, h₂⟩
  choose K hk using cover
  let F := insert f (a.F ∪ ((fun p ↦ p.1 * p.2) '' (a.F ×ˢ a.F) ∪ ⋃ i, (K i : Set (X ≃ₜ X))))
  have hfF : F.Finite := (a.fin.union (((a.fin.prod a.fin).image _).union
    (finite_iUnion fun i ↦ (K i).finite_toSet))).insert _
  refine ⟨⟨w, hw, hn', F, hfF⟩, f, fun _ h ↦ .inr (.inl h), .inl rfl, ?_,
    fun i ↦ (hs i).trans inter_subset_left, ?_, ?_⟩
  · exact fun g hg k hke ↦ .inr (.inr (.inl ⟨(g, k), ⟨hg, hke⟩, rfl⟩))
  · intro i x
    obtain ⟨k, h, h'⟩ := hk i x
    exact ⟨k, .inr (.inr (.inr (mem_iUnion.2 ⟨i, h⟩))), h'⟩
  · exact fun g hg i j hij x hx y hy ↦ ht _ hg _ _ hij _ (hs i (subset_closure hx)).2 _
      (hs j (subset_closure hy)).2

include hm in
theorem distinct_orbits [Nonempty X] (mix : Mixing X) (U : I → Set X)
    (ho : ∀ i, IsOpen (U i)) (hu : ∀ i, (U i).Nonempty)
    (hd : Pairwise fun i j ↦ Disjoint (U i) (U j)) :
    ∃ z : I → X, ∀ i j, i ≠ j → ∀ k : X ≃ₜ X, k (z i) ≠ z j := by
  choose b f hb using steps hm mix U ho hd
  let a (n : ℕ) : Stage X I :=
    Nat.rec (motive := fun _ ↦ Stage X I) ⟨U, ho, hu, {1}, finite_singleton _⟩
      (fun _ s ↦ b s) n
  have hinc : Monotone fun n ↦ (a n).F := monotone_nat_of_le_succ fun n ↦ (hb (a n)).1
  let S := ⋃ n, (a n).F
  have hs : (1 : X ≃ₜ X) ∈ S := mem_iUnion.2 ⟨0, rfl⟩
  have hc : ∀ g ∈ S, ∀ k ∈ S, g * k ∈ S := by
    intro g hg k hk
    obtain ⟨m, hm⟩ := mem_iUnion.1 hg
    obtain ⟨n, hn⟩ := mem_iUnion.1 hk
    exact mem_iUnion.2 ⟨max m n + 1, (hb (a (max m n))).2.2.1 _ (hinc (le_max_left _ _) hm)
      _ (hinc (le_max_right _ _) hn)⟩
  obtain ⟨Z, hz, ⟨p, hp⟩, hinv, hmin⟩ := minimal_piece S hs hc
  have points (i : I) : ∃ x ∈ Z, ∀ n, x ∈ (a n).W i := by
    let T (n : ℕ) := Z ∩ closure ((a (n + 1)).W i)
    have hT (n : ℕ) : IsClosed (T n) := hz.inter isClosed_closure
    have hn (n : ℕ) : (T n).Nonempty := by
      obtain ⟨k, hk, h⟩ := (hb (a n)).2.2.2.2.1 i p
      exact ⟨k p, hinv _ (mem_iUnion.2 ⟨n + 1, hk⟩) hp, subset_closure h⟩
    have hsub (n : ℕ) : T (n + 1) ⊆ T n := fun _ h ↦
      ⟨h.1, subset_closure ((hb (a (n + 1))).2.2.2.1 i h.2)⟩
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      T hsub hn (hT 0).isCompact hT
    exact ⟨x, (mem_iInter.1 hx 0).1, fun n ↦ (hb (a n)).2.2.2.1 i (mem_iInter.1 hx n).2⟩
  choose z hZ hz' using points
  refine ⟨z, fun i j hij k he ↦ ?_⟩
  let u (n : ℕ) := f (a n) (z i)
  obtain ⟨w, hw⟩ := exists_clusterPt_of_compactSpace (Filter.map u atTop)
  have huZ : w ∈ Z := by
    have h1 : ∀ᶠ n in atTop, u n ∈ Z := Eventually.of_forall fun n ↦
      hinv _ (mem_iUnion.2 ⟨n + 1, (hb (a n)).2.1⟩) (hZ i)
    exact hz.mem_of_frequently_of_tendsto (hw.frequently' h1) tendsto_id
  let V := U i ∩ k ⁻¹' U j
  have hv : IsOpen V := (ho i).inter ((ho j).preimage k.continuous)
  have hzi : z i ∈ V := ⟨hz' i 0, show k (z i) ∈ U j by rw [he]; exact hz' j 0⟩
  obtain ⟨_, h, g, hg, rfl⟩ := mem_closure_iff.1 (hmin _ huZ (hZ i)) _ hv hzi
  obtain ⟨N, hN⟩ := mem_iUnion.1 hg
  have hh : ∃ᶠ n in atTop, g (u n) ∈ V :=
    (show MapClusterPt w atTop u from hw).frequently
      (p := fun z ↦ g z ∈ V) ((hv.preimage g.continuous).mem_nhds h)
  obtain ⟨n, ⟨h₁, h₂⟩, hn⟩ := (hh.and_eventually (eventually_ge_atTop N)).exists
  apply (hb (a n)).2.2.2.2.2 _ (hinc hn hN) i j hij _ (hz' i (n + 1)) _ (hz' j (n + 1)) h₁
  change k (g (f (a n) (z i))) ∈ U j at h₂
  rwa [commute k g, commute k (f (a n)), he] at h₂

variable [Infinite X] [FinitelyManyOrbitsSpace X]

include hm in
theorem not_mix : ¬ Mixing X := by
  classical
  intro mix
  obtain ⟨S, hS, h⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  let : Fintype S := hS.fintype
  let I := Fin (Fintype.card S + 1)
  let p (i : I) := Infinite.natEmbedding X i.val
  have hi : Injective p := (Infinite.natEmbedding X).injective.comp Fin.val_injective
  obtain ⟨U, ho, hd⟩ := (finite_range p).t2_separation
  obtain ⟨z, hz⟩ := distinct_orbits hm mix (fun i ↦ U (p i)) (fun i ↦ (ho _).2)
    (fun i ↦ ⟨_, (ho _).1⟩) (fun i j hij ↦ hd (mem_range_self i) (mem_range_self j) (hi.ne hij))
  have hz' (i : I) : ∃ s : S, ∃ g : X ≃ₜ X, g s.val = z i := by
    obtain ⟨s, hs, hg⟩ := h (z i)
    exact ⟨⟨s, hs⟩, hg⟩
  choose s g hg using hz'
  obtain ⟨i, j, hn, he⟩ := Fintype.exists_ne_map_eq_of_card_lt s (by simp [I])
  apply hz i j hn ((g i).symm.trans (g j))
  rw [Homeomorph.trans_apply, ← hg i, Homeomorph.symm_apply_apply, he, hg]

/-! ### Connectedness of the minimal region -/

omit [FinitelyManyOrbitsSpace X] [CompactSpace X] [Infinite X] in
include hm in
theorem free_action {g : X ≃ₜ X} {x : X} (h : g x = x) : g = 1 := by
  apply Homeomorph.ext
  exact congrFun ((hm x).equalizer g.continuous continuous_id
    (funext fun k ↦ (commute g k x).trans (congrArg k h)))

variable [TorsionHomeomorphismGroup X]

omit [FinitelyManyOrbitsSpace X] [CompactSpace X] [Infinite X] [TorsionHomeomorphismGroup X] in
include hm in
theorem clopen_all {g : X ≃ₜ X} (h : g ≠ 1) {A : Set X} (ha : IsClopen A)
    (hne : A.Nonempty) (hi : ∀ x, x ∈ A ↔ g x ∈ A) : A = univ := by
  obtain ⟨x, hx⟩ := hne
  exact eq_univ_of_forall fun y ↦ supported_motion ha g hi hx
    (fun he ↦ h (free_action hm he)) (hm x y)

omit [FinitelyManyOrbitsSpace X] [CompactSpace X] in
include hm in
theorem minimal_connected : PreconnectedSpace X := by
  classical
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  have hi : Infinite (X ≃ₜ X) := by
    by_contra! h
    have he := (finite_range fun g : X ≃ₜ X ↦ g x).isClosed.closure_eq
    exact infinite_univ ((finite_range fun g : X ≃ₜ X ↦ g x).subset fun y _ ↦
      he ▸ hm x y)
  obtain ⟨g, hg⟩ := exists_ne (1 : X ≃ₜ X)
  let H := Subgroup.closure (({g} : Finset (X ≃ₜ X)) : Set (X ≃ₜ X))
  have hH : Finite H := finite_generated _
  have hgH : g ∈ H := Subgroup.subset_closure (Finset.mem_singleton_self g)
  have meets {B : Set X} (hb : IsClopen B) (hn : B.Nonempty) :
      ∃ t : H, t.val x ∈ B := by
    let C := ⋃ t : H, t.val ⁻¹' B
    have hc : IsClopen C := ⟨isClosed_iUnion_of_finite fun t ↦
      hb.isClosed.preimage t.val.continuous, isOpen_iUnion fun t ↦
      hb.isOpen.preimage t.val.continuous⟩
    have he : C.Nonempty := ⟨hn.some, mem_iUnion.2 ⟨1, hn.some_mem⟩⟩
    have hi (z : X) : z ∈ C ↔ g z ∈ C := by
      constructor
      · intro hz
        obtain ⟨t, ht⟩ := mem_iUnion.1 hz
        refine mem_iUnion.2 ⟨t * (⟨g, hgH⟩ : H)⁻¹, ?_⟩
        change t.val (g.symm (g z)) ∈ B
        rwa [Homeomorph.symm_apply_apply]
      · intro hz
        obtain ⟨t, ht⟩ := mem_iUnion.1 hz
        exact mem_iUnion.2 ⟨t * (⟨g, hgH⟩ : H), ht⟩
    exact mem_iUnion.1 (show x ∈ C by rw [clopen_all hm hg hc he hi]; exact mem_univ _)
  refine preconnectedSpace_iff_clopen.2 fun A ha ↦ ?_
  by_cases he : A = ∅
  · exact .inl he
  right
  let F (k : X ≃ₜ X) := {t : H | k (t.val x) ∈ A}
  obtain ⟨k, l, heq, hkl⟩ := Function.not_injective_iff.1 (not_injective_infinite_finite F)
  have key (a b : X ≃ₜ X) (hab : F a = F b) (y : X) (hy : a y ∈ A) : b y ∈ A := by
    by_contra hn
    obtain ⟨t, ht, ht'⟩ := meets ((ha.preimage a.continuous).inter
      (ha.preimage b.continuous).compl) ⟨y, hy, hn⟩
    exact ht' (show t ∈ F b from hab ▸ ht)
  refine clopen_all hm (g := k.symm.trans l) ?_ ha (ne_empty_iff_nonempty.1 he) ?_
  · intro h
    apply hkl
    ext z
    have hh : l (k.symm (k z)) = k z := DFunLike.congr_fun h (k z)
    simpa using hh.symm
  · intro y
    simpa using (show k (k.symm y) ∈ A ↔ l (k.symm y) ∈ A from
      ⟨key k l heq _, key l k heq.symm _⟩)

include hm in
theorem impossible : False := by
  obtain ⟨R⟩ := gap_of_failure (not_mix hm)
  obtain ⟨m⟩ := mean (Classical.arbitrary X)
  obtain ⟨f⟩ := factor hm m R
  have := minimal_connected hm
  exact no_factor hm f

end

/-- A compact Hausdorff space with finitely many orbits and abelian, periodic
homeomorphism group is finite. -/
public theorem finite_of_abelian_torsion (X : Type) [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [FinitelyManyOrbitsSpace X] [TorsionHomeomorphismGroup X]
    [AbelianHomeomorphismGroup X] : Finite X := by
  classical
  by_contra hn
  have : Infinite X := ⟨hn⟩
  obtain ⟨x, hi, h, hm⟩ := exists_clopen_hull (X := X)
  have : Infinite (hull x) := hi.to_subtype
  have : CompactSpace (hull x) := isCompact_iff_compactSpace.1 h.isClosed.isCompact
  have : AbelianHomeomorphismGroup (hull x) := abelianHomeomorphismGroup_of_isClopen h
  have : FinitelyManyOrbitsSpace (hull x) := finite_orbits_hull x
  let C := hull x
  let e : C ⊕ ↥(Cᶜ) ≃ₜ X := (Equiv.Set.sumCompl C).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
    (isOpenMap_sum.mpr ⟨h.isOpen.isOpenMap_subtypeVal, h.compl.isOpen.isOpenMap_subtypeVal⟩)
  have : TorsionHomeomorphismGroup (C ⊕ ↥(Cᶜ)) :=
    (Homeomorph.torsionHomeomorphismGroup_iff e).mpr inferInstance
  have : TorsionHomeomorphismGroup (hull x) := (sum_torsion_reflects (X := C) (Y := ↥(Cᶜ))).1
  exact impossible (dense_orbits_hull x hm)

open HomeomorphismProfiles

/-- **TBE-OP-6078.** Finiteness contradicts nonmetrizability. -/
public theorem op6078 : ¬HomeomorphismProfile00011100001000001110000 := by
  rintro ⟨X, t, h₂, hc, -, hn, ha, ht, hf, -⟩
  have := finite_of_abelian_torsion X
  exact hn inferInstance

assert_standard_axioms op6078

/-- **TBE-OP-6080.** The same obstruction holds without separability. -/
public theorem op6080 : ¬HomeomorphismProfile00011100001000101110000 := by
  rintro ⟨X, t, h₂, hc, -, hn, ha, ht, hf, -⟩
  have := finite_of_abelian_torsion X
  exact hn inferInstance

assert_standard_axioms op6080

end TopologyByExample.OpenProblems.Resolved.ProfileAbelian
