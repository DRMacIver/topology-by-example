/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.OpenProblems.QagtPartQ2
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.UrysohnsLemma

/-!
# Dense metrizable subspaces of monotonically monolithic compacta

These are the questions of V. V. Tkachuk, *Lifting the Collins–Roscoe property by condensations*,
Questions 4.8–4.10. We use the finite-set characterization and the Collins–Roscoe implication
of G. Gruenhage, *Monotonically monolithic spaces, Corson compacts, and D-spaces*, §3.

Successively refine disjoint open families with dense union. Each open carries finitely many
marks, including the marks of its ancestors. At step `n` its children decide the first `n + 1`
closed network sets for every subset of those marks. At points reached by all levels the
resulting opens form a neighborhood base. Under the countable chain condition the marks give
a countable dense subset and hence a countable network on the whole compactum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace Filter
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0648

variable {X : Type*} [TopologicalSpace X]

/-- Any nonempty open set has a smaller one on whose closure finitely many closed-set
membership tests are constant. -/
private theorem refine_open [RegularSpace X] {ι : Type*} (C : ι → Set X) (s : Finset ι)
    {W : Set X} (ho : IsOpen W) (hne : W.Nonempty) :
    ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ closure V ⊆ W ∧
      ∀ i ∈ s, (closure V ∩ closure (C i)).Nonempty → V ⊆ closure (C i) := by
  classical
  induction s using Finset.induction_on generalizing W with
  | empty =>
    obtain ⟨x, hx⟩ := hne
    obtain ⟨K, hxK, hK, hKW⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hx)
    exact ⟨interior K, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.2 hxK⟩,
      (closure_minimal interior_subset hK).trans hKW, by simp⟩
  | @insert i s _ ih =>
    by_cases h : W ⊆ closure (C i)
    · obtain ⟨V, hVo, hVn, hVW, hV⟩ := ih ho hne
      refine ⟨V, hVo, hVn, hVW, fun j hj hhit ↦ ?_⟩
      rcases Finset.mem_insert.1 hj with rfl | hj
      · exact subset_closure.trans (hVW.trans h)
      · exact hV j hj hhit
    obtain ⟨x, hx, hxc⟩ := not_subset.1 h
    obtain ⟨V, hVo, hVn, hVW, hV⟩ :=
      ih (ho.inter isClosed_closure.isOpen_compl) ⟨x, hx, hxc⟩
    refine ⟨V, hVo, hVn, hVW.trans inter_subset_left, fun j hj hhit ↦ ?_⟩
    rcases Finset.mem_insert.1 hj with rfl | hj
    · obtain ⟨y, hy, hyC⟩ := hhit
      exact ((hVW hy).2 hyC).elim
    · exact hV j hj hhit

/-- A family refining every nonempty open set has a disjoint subfamily with dense union. -/
private theorem dense_disjoint {S : Set (Set X)}
    (href : ∀ W : Set X, IsOpen W → W.Nonempty → ∃ V ∈ S, V.Nonempty ∧ V ⊆ W) :
    ∃ M ⊆ S, M.PairwiseDisjoint id ∧ Dense (⋃₀ M) := by
  obtain ⟨M, ⟨hMS, hdis⟩, hmax⟩ :=
    zorn_subset {M : Set (Set X) | M ⊆ S ∧ M.PairwiseDisjoint id} fun c hc hchain ↦ by
      refine ⟨⋃₀ c, ⟨sUnion_subset fun T hT ↦ (hc hT).1, ?_⟩,
        fun T hT ↦ subset_sUnion_of_mem hT⟩
      intro U hU V hV hne
      obtain ⟨T, hT, hUT⟩ := mem_sUnion.1 hU
      obtain ⟨R, hR, hVR⟩ := mem_sUnion.1 hV
      rcases hchain.total hT hR with h | h
      · exact (hc hR).2 (h hUT) hVR hne
      · exact (hc hT).2 hUT (h hVR) hne
  refine ⟨M, hMS, hdis, dense_iff_inter_open.2 fun W ho hne ↦ ?_⟩
  obtain ⟨V, hVS, ⟨x, hx⟩, hVW⟩ := href W ho hne
  by_contra hmiss
  have hadd : (insert V M).PairwiseDisjoint id := by
    rw [pairwiseDisjoint_insert]
    refine ⟨hdis, fun U hU _ ↦ disjoint_left.2 fun y hy hyU ↦ ?_⟩
    exact hmiss ⟨y, hVW hy, mem_sUnion.2 ⟨U, hU, hyU⟩⟩
  have hVM : V ∈ M := hmax ⟨insert_subset hVS hMS, hadd⟩ (subset_insert V M) (mem_insert V M)
  exact hmiss ⟨x, hVW hx, mem_sUnion.2 ⟨V, hVM, hx⟩⟩

/-- The finite labels keep track of the points marked so far along each branch. -/
private structure Level (X : Type*) [TopologicalSpace X] where
  cells : Set (Set X)
  opened : ∀ U ∈ cells, IsOpen U
  disjoint : cells.PairwiseDisjoint id
  dense : Dense (⋃₀ cells)
  marks : cells → Finset X
  hit : ∀ U : cells, (U.val ∩ (marks U : Set X)).Nonempty

private theorem Level.unique (L : Level X) {U V : L.cells} {x : X}
    (hx : x ∈ U.val) (hy : x ∈ V.val) : U = V :=
  Subtype.ext (L.disjoint.elim U.property V.property fun h ↦ disjoint_left.1 h hx hy)

private noncomputable def root (X : Type*) [TopologicalSpace X] : Level X where
  cells := {U | U = univ ∧ U.Nonempty}
  opened := by rintro U ⟨rfl, _⟩; exact isOpen_univ
  disjoint := by rintro U ⟨rfl, _⟩ V ⟨rfl, _⟩ h; exact (h rfl).elim
  dense := fun x ↦ subset_closure <| mem_sUnion.2 ⟨univ, ⟨rfl, ⟨x, trivial⟩⟩, trivial⟩
  marks := fun U ↦ {U.property.2.choose}
  hit := fun U ↦ ⟨_, U.property.2.choose_spec, Finset.mem_singleton_self _⟩

/-- A child lies inside its parent and decides all currently scheduled tests. -/
private def Child (N : Finset X → ℕ → Set X) (n : ℕ) (L : Level X)
    (V : Set X) (U : L.cells) : Prop :=
  closure V ⊆ U.val ∧ ∀ F ⊆ L.marks U, ∀ i ≤ n,
    (closure V ∩ closure (N F i)).Nonempty → V ⊆ closure (N F i)

private def Step (N : Finset X → ℕ → Set X) (n : ℕ) (L M : Level X) : Prop :=
  ∀ V : M.cells, ∃ U : L.cells, Child N n L V.val U ∧ L.marks U ⊆ M.marks V

private theorem next_level [RegularSpace X] (N : Finset X → ℕ → Set X) (n : ℕ) (L : Level X) :
    ∃ M : Level X, Step N n L M := by
  classical
  let S : Set (Set X) := {V | IsOpen V ∧ V.Nonempty ∧ ∃ U, Child N n L V U}
  have href : ∀ W : Set X, IsOpen W → W.Nonempty → ∃ V ∈ S, V.Nonempty ∧ V ⊆ W := by
    intro W ho hne
    obtain ⟨x, hx, hxc⟩ := L.dense.inter_open_nonempty W ho hne
    obtain ⟨T, hT, hxT⟩ := mem_sUnion.1 hxc
    let U : L.cells := ⟨T, hT⟩
    obtain ⟨V, hVo, hVn, hVW, hV⟩ := refine_open (Function.uncurry N)
      ((L.marks U).powerset ×ˢ Finset.range (n + 1))
      (ho.inter (L.opened T hT)) ⟨x, hx, hxT⟩
    refine ⟨V, ⟨hVo, hVn, U, hVW.trans inter_subset_right, ?_⟩,
      hVn, subset_closure.trans (hVW.trans inter_subset_left)⟩
    intro F hF i hi
    exact hV (F, i) (Finset.mem_product.2
      ⟨Finset.mem_powerset.2 hF, Finset.mem_range.2 (Nat.lt_succ_of_le hi)⟩)
  obtain ⟨M, hMS, hdis, hdense⟩ := dense_disjoint href
  choose parent hp using fun V : M ↦ (hMS V.property).2.2
  choose a ha using fun V : M ↦ (hMS V.property).2.1
  refine ⟨⟨M, fun _ h ↦ (hMS h).1, hdis, hdense,
      fun V ↦ insert (a V) (L.marks (parent V)),
      fun V ↦ ⟨a V, ha V, Finset.mem_insert_self _ _⟩⟩,
    fun V ↦ ⟨parent V, hp V, Finset.subset_insert _ _⟩⟩

private theorem levels [RegularSpace X] (N : Finset X → ℕ → Set X) :
    ∃ L : ℕ → Level X, ∀ n, Step N n (L n) (L (n + 1)) := by
  choose grow hg using next_level N
  let L : ℕ → Level X := Nat.rec (root X) grow
  exact ⟨L, fun n ↦ hg n (L n)⟩

/-- Enumerated tests whose closures give external networks for the closures of arbitrary sets. -/
private def Networks (N : Finset X → ℕ → Set X) : Prop :=
  ∀ A : Set X, ∀ x ∈ closure A, ∀ W ∈ 𝓝 x, ∃ F : Finset X, (F : Set X) ⊆ A ∧
    ∃ i, x ∈ closure (N F i) ∧ closure (N F i) ⊆ W

private theorem networks [RegularSpace X] (h : TkachukCpVol4.IsMonotonicallyMonolithic X) :
    ∃ N : Finset X → ℕ → Set X, Networks N := by
  obtain ⟨G, hc, he⟩ := h
  choose N hN using fun F ↦ countable_iff_exists_subset_range.1 (hc F)
  refine ⟨N, fun A x hx W hW ↦ ?_⟩
  obtain ⟨K, hxK, hK, hKW⟩ := exists_mem_nhds_isClosed_subset hW
  obtain ⟨C, hC, hxc, hCK⟩ :=
    he A x hx (interior K) isOpen_interior (mem_interior_iff_mem_nhds.2 hxK)
  obtain ⟨F, hF⟩ := mem_iUnion.1 hC
  obtain ⟨i, rfl⟩ := hN F.val hF
  exact ⟨F.val, F.property, i, subset_closure hxc,
    (closure_minimal (hCK.trans interior_subset) hK).trans hKW⟩

/-- Compactness supplies a point both in every branch closure and in the closure of
the marks. Each neighborhood of this point contains an entire branch member. -/
private theorem branch_basis [CompactSpace X] [T2Space X]
    {N : Finset X → ℕ → Set X} (hN : Networks N)
    {L : ℕ → Level X} (hs : ∀ n, Step N n (L n) (L (n + 1)))
    (U : ∀ n, (L n).cells) {x : X} (hx : ∀ n, x ∈ (U n).val) :
    ∀ W ∈ 𝓝 x, ∃ n, (U n).val ⊆ W := by
  let B (n : ℕ) : Finset X := (L n).marks (U n)
  let A : Set X := ⋃ n, (B n : Set X)
  have hstep (n : ℕ) : Child N n (L n) (U (n + 1)).val (U n) ∧ B n ⊆ B (n + 1) := by
    obtain ⟨V, hV, hm⟩ := hs n (U (n + 1))
    have heq := (L n).unique (hV.1 (subset_closure (hx (n + 1)))) (hx n)
    subst V
    exact ⟨hV, hm⟩
  have hmono : Monotone B := monotone_nat_of_le_succ fun n ↦ (hstep n).2
  let K (n : ℕ) := closure A ∩ closure (U n).val
  have hclosed (n : ℕ) : IsClosed (K n) := isClosed_closure.inter isClosed_closure
  have hne (n : ℕ) : (K n).Nonempty := by
    obtain ⟨a, ha, haB⟩ := (L n).hit (U n)
    exact ⟨a, subset_closure (mem_iUnion.2 ⟨n, haB⟩), subset_closure ha⟩
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K
    (fun n ↦ inter_subset_inter_right _ ((hstep n).1.1.trans subset_closure))
    hne (hclosed 0).isCompact hclosed
  have hb (W : Set X) (hW : W ∈ 𝓝 p) : ∃ n, (U n).val ⊆ W := by
    obtain ⟨F, hF, i, hpi, hiW⟩ := hN A p (mem_iInter.1 hp 0).1 W hW
    have he : ∀ᶠ n in atTop, ∀ a ∈ F, a ∈ B n := by
      refine (eventually_all_finset F).2 fun a ha ↦ ?_
      obtain ⟨m, hm⟩ := mem_iUnion.1 (hF ha)
      exact (eventually_ge_atTop m).mono fun _ hmn ↦ hmono hmn hm
    obtain ⟨n, hFn, hin⟩ := (he.and (eventually_ge_atTop i)).exists
    exact ⟨n + 1, ((hstep n).1.2 F (fun _ ↦ hFn _) i hin
      ⟨p, (mem_iInter.1 hp (n + 1)).2, hpi⟩).trans hiW⟩
  have heq : p = x := by
    by_contra h
    obtain ⟨n, hn⟩ := hb {x}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds h)
    exact hn (hx n) rfl
  exact heq ▸ hb

private def core (L : ℕ → Level X) : Set X := ⋂ n, ⋃₀ (L n).cells

private theorem dense_core [BaireSpace X] (L : ℕ → Level X) : Dense (core L) :=
  dense_iInter_of_isOpen (fun n ↦ isOpen_sUnion (L n).opened) (fun n ↦ (L n).dense)

private theorem exists_branch {L : ℕ → Level X} (x : core L) (n : ℕ) :
    ∃ U : (L n).cells, x.val ∈ U.val := by
  obtain ⟨U, hU, hx⟩ := mem_sUnion.1 (mem_iInter.1 x.property n)
  exact ⟨⟨U, hU⟩, hx⟩

/-- On the dense intersection, branch coordinates are locally constant. By the basis
property, the coordinate cylinders generate the subspace topology. -/
private theorem core_metrizable [CompactSpace X] [T2Space X]
    {N : Finset X → ℕ → Set X} (hN : Networks N)
    {L : ℕ → Level X} (hs : ∀ n, Step N n (L n) (L (n + 1))) :
    MetrizableSpace (core L) := by
  choose U hU using exists_branch (L := L)
  let code : core L → ℕ → WithDiscreteTopology (Set X) :=
    fun x n ↦ WithTopology.toTopology ⊥ (U x n).val
  have hc : Continuous code := by
    refine continuous_pi fun n ↦ IsLocallyConstant.continuous ?_
    refine (IsLocallyConstant.iff_eventually_eq _).2 fun x ↦ ?_
    have hopen := ((L n).opened _ (U x n).property).preimage
      (continuous_subtypeVal (p := fun x ↦ x ∈ core L))
    filter_upwards [hopen.mem_nhds (hU x n)] with y hy
    exact congrArg (fun V : (L n).cells ↦ WithTopology.toTopology ⊥ V.val)
      ((L n).unique (hU y n) hy)
  have hi : IsInducing code := by
    refine isInducing_iff_nhds.2 fun x ↦ le_antisymm
      (tendsto_iff_comap.1 (hc.continuousAt (x := x))) ?_
    intro S hS
    obtain ⟨W, hW, hWS⟩ := (mem_nhds_subtype _ _ _).1 hS
    obtain ⟨n, hn⟩ := branch_basis hN hs (U x) (hU x) W hW
    let C : Set (ℕ → WithDiscreteTopology (Set X)) := {f | f n = code x n}
    have ho : IsOpen C := (isOpen_discrete {code x n}).preimage
      (continuous_apply n (A := fun _ : ℕ ↦ WithDiscreteTopology (Set X)))
    refine mem_comap.2 ⟨C, ho.mem_nhds rfl, fun y hy ↦ hWS (hn ?_)⟩
    have heq : (U y n).val = (U x n).val :=
      congrArg WithTopology.ofTopology (show code y n = code x n from hy)
    exact heq ▸ hU y n
  exact hi.isEmbedding.metrizableSpace

/-- The supremum defining cellularity is bounded even before imposing ccc. -/
private theorem countable_cells (hccc : topCellularity X ≤ ℵ₀) (L : Level X) :
    Countable L.cells := by
  apply Cardinal.mk_le_aleph0_iff.1
  refine le_trans (le_csSup ?_ ?_) hccc
  · refine ⟨#(Set X), ?_⟩
    rintro κ ⟨S, _, _, rfl⟩
    exact Cardinal.mk_set_le S
  · exact ⟨L.cells, fun U hU ↦ ⟨L.opened _ hU, (L.hit ⟨U, hU⟩).mono inter_subset_left⟩,
      L.disjoint, rfl⟩

/-- If each level is countable, all the marks together give a countable dense set. -/
private theorem dense_marks [CompactSpace X] [T2Space X]
    {N : Finset X → ℕ → Set X} (hN : Networks N)
    {L : ℕ → Level X} (hs : ∀ n, Step N n (L n) (L (n + 1)))
    (hccc : topCellularity X ≤ ℵ₀) :
    ∃ A : Set X, A.Countable ∧ Dense A := by
  let A : Set X := ⋃ (n : ℕ) (U : (L n).cells), ((L n).marks U : Set X)
  have hc : A.Countable := by
    refine countable_iUnion fun n ↦ ?_
    have := countable_cells hccc (L n)
    exact countable_iUnion fun U ↦ ((L n).marks U).finite_toSet.countable
  refine ⟨A, hc, dense_iff_inter_open.2 fun W ho hne ↦ ?_⟩
  obtain ⟨x, hxW, hx⟩ := (dense_core L).inter_open_nonempty W ho hne
  choose U hU using exists_branch (L := L) ⟨x, hx⟩
  obtain ⟨n, hn⟩ := branch_basis hN hs U hU W (ho.mem_nhds hxW)
  obtain ⟨a, haU, ha⟩ := (L n).hit (U n)
  exact ⟨a, hn haU, mem_iUnion.2 ⟨n, mem_iUnion.2 ⟨U n, ha⟩⟩⟩

/-- A countable dense set supplies countably many closed network sets. Urysohn functions
on disjoint pairs embed the compact space into a countable product of real lines. -/
private theorem metrizable_of_dense [CompactSpace X] [T2Space X]
    {N : Finset X → ℕ → Set X} (hN : Networks N)
    {A : Set X} (hc : A.Countable) (hd : Dense A) : MetrizableSpace X := by
  let S : Set (Finset X) := {F | (F : Set X) ⊆ A}
  have hS : S.Countable := by
    apply Set.Countable.mono _ ((countable_ofPred_finite_subset hc).preimage
      (f := fun F : Finset X ↦ (F : Set X)) Finset.coe_injective)
    intro F hF
    exact ⟨F.finite_toSet, hF⟩
  have := hS.to_subtype
  let I := S × ℕ
  let C (i : I) := closure (N i.1.val i.2)
  let J := {ij : I × I // Disjoint (C ij.1) (C ij.2)}
  choose f hf0 hf1 _ using fun j : J ↦
    exists_continuous_zero_one_of_isClosed isClosed_closure isClosed_closure j.property
  let e : X → J → ℝ := fun x j ↦ f j x
  have he : Continuous e := continuous_pi fun j ↦ (f j).continuous
  have hi : Function.Injective e := by
    intro x y hxy
    by_contra hne
    obtain ⟨U, V, hoU, hoV, hx, hy, hUV⟩ := t2_separation hne
    obtain ⟨F, hF, i, hxi, hiU⟩ := hN A x (hd x) U (hoU.mem_nhds hx)
    obtain ⟨G, hG, k, hyk, hkV⟩ := hN A y (hd y) V (hoV.mem_nhds hy)
    let j : J := ⟨((⟨F, hF⟩, i), (⟨G, hG⟩, k)), hUV.mono hiU hkV⟩
    exact zero_ne_one ((hf0 j hxi).symm.trans ((congrFun hxy j).trans (hf1 j hyk)))
  exact (he.isClosedEmbedding hi).isEmbedding.metrizableSpace

/-- Gruenhage's reduction of the Collins–Roscoe property to monotone monolithicity.
Assign to each finite set the union of its points' families. -/
private theorem of_collinsRoscoe (h : QagtPartQ2.IsCollinsRoscoeSpace X) :
    TkachukCpVol4.IsMonotonicallyMonolithic X := by
  obtain ⟨G, hc, hg⟩ := h
  refine ⟨fun F ↦ ⋃ y ∈ (F : Set X), G y,
    fun F ↦ F.finite_toSet.countable.biUnion fun y _ ↦ hc y, ?_⟩
  intro A x hx U ho hxU
  obtain ⟨V, hVo, hxV, _, hV⟩ := hg x U ho hxU
  obtain ⟨y, hyV, hy⟩ := mem_closure_iff.1 hx V hVo hxV
  obtain ⟨P, hP, hxP, hPU⟩ := hV y hyV
  refine ⟨P, mem_iUnion.2 ⟨⟨{y}, by simpa using hy⟩, ?_⟩, hxP, hPU⟩
  exact mem_iUnion.2 ⟨y, mem_iUnion.2 ⟨Finset.mem_singleton_self _, hP⟩⟩

public section

/-- TBE-OP-0648. A monotonically monolithic ccc compact Hausdorff space is metrizable. -/
theorem ccc_metrizable : TkachukCpVol4.MonotonicallyMonolithicCompactCccMetrizable := by
  intro X _ _ _ _ h hccc
  obtain ⟨N, hN⟩ := networks h
  obtain ⟨L, hs⟩ := levels N
  obtain ⟨A, hc, hd⟩ := dense_marks hN hs hccc
  exact metrizable_of_dense hN hc hd

/-- TBE-OP-1791. Every monotonically monolithic compact Hausdorff space has a dense
metrizable subspace. -/
theorem dense_metrizable : QagtPartQ2.TkachukMonotonicallyMonolithicCompactDenseMetrizable := by
  intro X _ _ _ h
  obtain ⟨N, hN⟩ := networks h
  obtain ⟨L, hs⟩ := levels N
  exact ⟨core L, dense_core L, core_metrizable hN hs⟩

/-- TBE-OP-0851. The dense subspace theorem with the book's standing Tychonoff assumption. -/
theorem dense_metrizable_cp : TkachukCpVol4.MonotonicallyMonolithicCompactDenseMetrizable :=
  fun X _ _ hK hT h ↦ dense_metrizable X hK hT h

/-- TBE-OP-2197. Every Collins–Roscoe compact Hausdorff space has a dense metrizable subspace. -/
theorem collinsRoscoe_dense_metrizable : QagtPartQ2.TkachukCollinsRoscoeCompactDenseMetrizable :=
  fun X _ hK hT h ↦ dense_metrizable X hK hT (of_collinsRoscoe h)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0648
