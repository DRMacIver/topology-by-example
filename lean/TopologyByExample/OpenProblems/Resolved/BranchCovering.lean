/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.Spaces.NovakTightness

/-!
# Point-countable `k`-networks and compact-covering closed maps

There is a compact-covering closed map from a space with a point-countable `k`-network onto a
space whose compact subsets are metrizable, such that the image has no point-countable
`k`-network. This answers Question 2.2 in the survey of S. Lin and J. Zhang on point-countable
covers.

The image is the space of the finite and infinite binary sequences, where the finite sequences are
isolated and an infinite sequence `a` is the limit of its initial segments. It has no
point-countable `k`-network, because the neighbourhoods of the uncountably many infinite sequences
give different members that meet the countable set of finite sequences. The domain replaces each
infinite sequence `a` by a copy of Novák's countably compact subspace `P` of `βℕ`, all of whose
compact subsets are finite, and has one copy of the union of the branches in `F` for each finite
set `F` of infinite sequences. This copy converges along each branch in `F` to one point of `P`
that depends on `F` only.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BranchCovering

open SpmAndArxivSurveys

/-- The infinite binary sequences. -/
private abbrev A : Type := ℕ → Bool

/-- The finite binary sequences. -/
private abbrev D : Type := Σ n : ℕ, Fin n → Bool

/-- The finite sequence `d` is an initial segment of `a`. -/
private def On (a : A) (d : D) : Prop := ∀ i, d.2 i = a i

/-- The initial segment of `a` of length `n`. -/
private def seg (a : A) (n : ℕ) : D := ⟨n, fun i ↦ a i⟩

private theorem on_seg (a : A) (n : ℕ) : On a (seg a n) := fun _ ↦ rfl

private theorem On.eq_seg {a : A} : ∀ {d : D}, On a d → d = seg a d.1
  | ⟨_, _⟩, h => congrArg _ (funext h)

private theorem exists_on : ∀ d : D, ∃ a, On a d
  | ⟨n, s⟩ => ⟨fun i ↦ if h : i < n then s ⟨i, h⟩ else false, fun i ↦ by simp⟩

private theorem exists_bound {a b : A} (h : a ≠ b) : ∃ n, ∀ d, On a d → On b d → d.1 ≤ n := by
  obtain ⟨n, hn⟩ := Function.ne_iff.mp h
  refine ⟨n, fun d ha hb ↦ ?_⟩
  by_contra hlt
  exact hn ((ha ⟨n, not_le.mp hlt⟩).symm.trans (hb ⟨n, not_le.mp hlt⟩))

private theorem finite_on (a : A) (n : ℕ) : {d | On a d ∧ d.1 ≤ n}.Finite :=
  ((finite_Iic n).image (seg a)).subset fun d hd ↦ ⟨d.1, hd.2, hd.1.eq_seg.symm⟩

/-! ### The image -/

/-- The finite and infinite binary sequences. -/
private inductive Y : Type
  | dot (d : D)
  | lim (a : A)

private instance : TopologicalSpace Y where
  IsOpen U := ∀ a, Y.lim a ∈ U → ∃ n, ∀ d, On a d → n ≤ d.1 → Y.dot d ∈ U
  isOpen_univ _ _ := ⟨0, fun _ _ _ ↦ trivial⟩
  isOpen_inter U V hU hV a ha := by
    obtain ⟨n, hn⟩ := hU a ha.1
    obtain ⟨m, hm⟩ := hV a ha.2
    exact ⟨max n m, fun d hd h ↦ ⟨hn d hd (le_of_max_le_left h), hm d hd (le_of_max_le_right h)⟩⟩
  isOpen_sUnion S hS a := by
    rintro ⟨U, hU, ha⟩
    obtain ⟨n, hn⟩ := hS U hU a ha
    exact ⟨n, fun d hd h ↦ ⟨U, hU, hn d hd h⟩⟩

private theorem isOpen_Y {U : Set Y} :
    IsOpen U ↔ ∀ a, Y.lim a ∈ U → ∃ n, ∀ d, On a d → n ≤ d.1 → Y.dot d ∈ U := Iff.rfl

/-- The basic neighbourhoods of an infinite sequence. -/
private def B (a : A) (n : ℕ) : Set Y := insert (Y.lim a) (Y.dot '' {d | On a d ∧ n ≤ d.1})

private theorem lim_mem_B {a b : A} {n : ℕ} : Y.lim b ∈ B a n ↔ b = a := by simp [B]

private theorem dot_mem_B {a : A} {d : D} {n : ℕ} : Y.dot d ∈ B a n ↔ On a d ∧ n ≤ d.1 := by
  simp [B]

private theorem isClopen_B (a : A) (n : ℕ) : IsClopen (B a n) := by
  refine ⟨isOpen_compl_iff.mp fun b hb ↦ ?_, fun b hb ↦ ?_⟩
  · have hba : a ≠ b := fun h ↦ hb (lim_mem_B.mpr h.symm)
    obtain ⟨m, hm⟩ := exists_bound hba
    refine ⟨m + 1, fun d hd hmd h ↦ ?_⟩
    have := hm d (dot_mem_B.mp h).1 hd
    omega
  · rw [lim_mem_B] at hb
    exact ⟨n, fun d hd h ↦ dot_mem_B.mpr ⟨hb ▸ hd, h⟩⟩

private theorem isOpen_dots (S : Set D) : IsOpen (Y.dot '' S) := by
  rintro a ⟨d, -, hd⟩
  cases hd

private theorem isClopen_dot (d : D) : IsClopen {Y.dot d} := by
  refine ⟨isOpen_compl_iff.mp fun b _ ↦ ⟨d.1 + 1, fun e _ h he ↦ ?_⟩, ?_⟩
  · cases (show Y.dot e = Y.dot d from he)
    omega
  · rw [← image_singleton]
    exact isOpen_dots _

private theorem hasBasis_lim (a : A) : (𝓝 (Y.lim a)).HasBasis (fun _ ↦ True) (B a) := by
  refine ⟨fun U ↦ ⟨fun hU ↦ ?_, ?_⟩⟩
  · obtain ⟨V, hVU, hV, ha⟩ := mem_nhds_iff.mp hU
    obtain ⟨n, hn⟩ := hV a ha
    refine ⟨n, trivial, ?_⟩
    rintro _ (rfl | ⟨d, hd, rfl⟩)
    · exact hVU ha
    · exact hVU (hn d hd.1 hd.2)
  · rintro ⟨n, -, h⟩
    exact mem_of_superset ((isClopen_B a n).isOpen.mem_nhds (lim_mem_B.mpr rfl)) h

private instance : T2Space Y := by
  have key (y z : Y) (S : Set Y) (hS : IsClopen S) (hy : y ∈ S) (hz : z ∉ S) :
      ∃ u v : Set Y, IsOpen u ∧ IsOpen v ∧ y ∈ u ∧ z ∈ v ∧ Disjoint u v :=
    ⟨S, Sᶜ, hS.isOpen, hS.compl.isOpen, hy, hz, disjoint_compl_right⟩
  refine ⟨?_⟩
  rintro (d | a) z hne
  · exact key _ _ _ (isClopen_dot d) rfl hne.symm
  · rcases z with d | b
    · have h : Y.lim a ∉ ({Y.dot d} : Set Y) := hne
      obtain ⟨u, v, hu, hv, h1, h2, h3⟩ := key _ _ _ (isClopen_dot d) rfl h
      exact ⟨v, u, hv, hu, h2, h1, h3.symm⟩
    · exact key _ _ _ (isClopen_B a 0) (lim_mem_B.mpr rfl) fun h ↦ hne (by rw [lim_mem_B.mp h])

private instance : FirstCountableTopology Y := by
  refine ⟨?_⟩
  rintro (d | a)
  · rw [show 𝓝 (Y.dot d) = pure _ from isOpen_singleton_iff_nhds_eq_pure _ |>.mp
      (isClopen_dot d).isOpen]
    infer_instance
  · exact (hasBasis_lim a).isCountablyGenerated

/-- A compact set contains finitely many infinite sequences, and almost all of its finite sequences
are initial segments of them. -/
private theorem compact_Y {K : Set Y} (hK : IsCompact K) :
    ∃ F : Finset A, (∀ a, Y.lim a ∈ K ↔ a ∈ F) ∧
      {d | Y.dot d ∈ K ∧ ∀ a ∈ F, ¬ On a d}.Finite := by
  let U : Y → Set Y
    | Y.dot d => {Y.dot d}
    | Y.lim a => B a 0
  have hU (y : Y) : U y ∈ 𝓝 y := by
    rcases y with d | a
    · exact (isClopen_dot d).isOpen.mem_nhds rfl
    · exact (isClopen_B a 0).isOpen.mem_nhds (lim_mem_B.mpr rfl)
  obtain ⟨t, htK, ht⟩ := hK.elim_nhds_subcover U fun y _ ↦ hU y
  have hinj : Function.Injective Y.lim := fun a b h ↦ by
    injection h
  have hinj' : Function.Injective Y.dot := fun a b h ↦ by
    injection h
  have hlim (a : A) (ha : Y.lim a ∈ K) : Y.lim a ∈ t := by
    obtain ⟨y, hy, hay⟩ := mem_iUnion₂.mp (ht ha)
    rcases y with d | b
    · cases (show Y.lim a = Y.dot d from hay)
    · rw [lim_mem_B.mp hay]
      exact hy
  have hfin : {a | Y.lim a ∈ K}.Finite :=
    (t.finite_toSet.preimage hinj.injOn).subset hlim
  refine ⟨hfin.toFinset, fun a ↦ hfin.mem_toFinset.symm,
    (t.finite_toSet.preimage hinj'.injOn).subset ?_⟩
  rintro d ⟨hd, hno⟩
  obtain ⟨y, hy, hdy⟩ := mem_iUnion₂.mp (ht hd)
  rcases y with e | b
  · have : Y.dot d = Y.dot e := hdy
    exact show Y.dot d ∈ t from this ▸ hy
  · exact absurd (dot_mem_B.mp hdy).1 (hno b (hfin.mem_toFinset.mpr (htK _ hy)))

private theorem metrizable_compact {K : Set Y} (hK : IsCompact K) : MetrizableSpace K := by
  obtain ⟨F, hF, -⟩ := compact_Y hK
  have hc : K.Countable := by
    refine ((F.countable_toSet.image Y.lim).union (countable_range Y.dot)).mono ?_
    rintro (d | a) h
    · exact Or.inr ⟨d, rfl⟩
    · exact Or.inl ⟨a, (hF a).mp h, rfl⟩
  have := hc.to_subtype
  have := isCompact_iff_compactSpace.mp hK
  have : SecondCountableTopology K := by
    infer_instance
  infer_instance

private theorem no_network (Q : Set (Set Y)) (hpc : IsPointCountableSet Q)
    (hQ : IsKNetworkFamily Q) : False := by
  have hcomp (a : A) : IsCompact (B a 0) := by
    have h : Tendsto (fun n ↦ Y.dot (seg a n)) atTop (𝓝 (Y.lim a)) :=
      (hasBasis_lim a).tendsto_right_iff.mpr fun n _ ↦ (eventually_ge_atTop n).mono fun m hm ↦
        dot_mem_B.mpr ⟨on_seg a m, hm⟩
    convert h.isCompact_insert_range using 1
    refine congrArg _ (Subset.antisymm ?_ ?_)
    · rintro _ ⟨d, hd, rfl⟩
      exact ⟨d.1, congrArg Y.dot hd.1.eq_seg.symm⟩
    · rintro _ ⟨n, rfl⟩
      exact ⟨_, ⟨on_seg a n, Nat.zero_le _⟩, rfl⟩
  have h1 (a : A) : ∃ q ∈ Q, q ⊆ B a 0 ∧ ∀ n, ∃ m, n ≤ m ∧ Y.dot (seg a m) ∈ q := by
    obtain ⟨T, hT, hc, hs⟩ := hQ _ _ (hcomp a) (isClopen_B a 0).isOpen Subset.rfl
    by_contra! hno
    have h2 (q : Set Y) : ∃ n, q ∈ T → ∀ m, n ≤ m → Y.dot (seg a m) ∉ q := by
      by_cases hq : q ∈ T
      · obtain ⟨n, hn⟩ := hno q (hT q hq) ((subset_biUnion_of_mem (u := fun q ↦ q) hq).trans hs)
        exact ⟨n, fun _ ↦ hn⟩
      · exact ⟨0, fun h ↦ absurd h hq⟩
    choose n hn using h2
    obtain ⟨q, hq, hmem⟩ := mem_iUnion₂.mp
      (hc (dot_mem_B.mpr ⟨on_seg a (T.sup n), Nat.zero_le _⟩))
    exact hn q hq _ (Finset.le_sup hq) hmem
  choose q hqQ hqB hq using h1
  have hinj : Function.Injective q := by
    intro a b hab
    by_contra hne
    obtain ⟨n, hn⟩ := exists_bound hne
    obtain ⟨m, hm, h⟩ := hq a (n + 1)
    have h' := (dot_mem_B.mp (hqB b (hab ▸ h))).1
    have : m ≤ n := hn _ (on_seg a m) h'
    omega
  choose m _ hm using fun a ↦ hq a 0
  have hcover : (univ : Set A) ⊆ ⋃ d : D, q ⁻¹' {P ∈ Q | Y.dot d ∈ P} := fun a _ ↦
    mem_iUnion.mpr ⟨seg a (m a), hqQ a, hm a⟩
  have hc : (univ : Set A).Countable :=
    (countable_iUnion fun d ↦ (hpc (Y.dot d)).preimage hinj).mono hcover
  have h3 : Cardinal.mk A = Cardinal.continuum := by simp
  have : Countable A := countable_univ_iff.mp hc
  have h2 : Cardinal.mk A ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
  exact absurd (h3 ▸ h2) Cardinal.aleph0_lt_continuum.not_ge

/-! ### The domain -/

/-- Novák's space. -/
private abbrev P : Type := NovakSpace.Carrier

private theorem exists_label : ∃ x : Finset A → P, Function.Injective x := by
  have h : Cardinal.mk (Finset A) ≤ Cardinal.mk P := by
    rw [NovakSpace.cardinal_carrier, Cardinal.mk_finset_of_infinite]
    refine le_trans ?_ (Cardinal.cantor Cardinal.continuum).le
    simp
  obtain ⟨x⟩ := h
  exact ⟨x, x.injective⟩

/-- An injective labelling of the finite sets of branches by points of Novák's space. -/
private noncomputable def lab : Finset A → P := exists_label.choose

private theorem lab_injective : Function.Injective lab := exists_label.choose_spec

/-- The points of the domain. -/
private inductive X : Type
  | fib (a : A) (z : P)
  | dot (F : Finset A) (d : D) (h : ∃ a ∈ F, On a d)

private instance : TopologicalSpace X where
  IsOpen U := ∀ a z, X.fib a z ∈ U → ∃ V : Set P, IsOpen V ∧ z ∈ V ∧ (∀ w ∈ V, X.fib a w ∈ U) ∧
    ∃ n, ∀ F d h, lab F ∈ V → On a d → n ≤ d.1 → X.dot F d h ∈ U
  isOpen_univ _ _ _ := ⟨univ, isOpen_univ, trivial, fun _ _ ↦ trivial, 0,
    fun _ _ _ _ _ _ ↦ trivial⟩
  isOpen_inter U V hU hV a z hz := by
    obtain ⟨O, hO, hzO, h1, n, hn⟩ := hU a z hz.1
    obtain ⟨O', hO', hzO', h1', n', hn'⟩ := hV a z hz.2
    exact ⟨O ∩ O', hO.inter hO', ⟨hzO, hzO'⟩, fun w hw ↦ ⟨h1 w hw.1, h1' w hw.2⟩, max n n',
      fun F d h hF hd hm ↦ ⟨hn F d h hF.1 hd (le_of_max_le_left hm),
        hn' F d h hF.2 hd (le_of_max_le_right hm)⟩⟩
  isOpen_sUnion S hS a z := by
    rintro ⟨U, hU, hz⟩
    obtain ⟨O, hO, hzO, h1, n, hn⟩ := hS U hU a z hz
    exact ⟨O, hO, hzO, fun w hw ↦ ⟨U, hU, h1 w hw⟩, n,
      fun F d h hF hd hm ↦ ⟨U, hU, hn F d h hF hd hm⟩⟩

/-- Membership in the basic neighbourhoods. -/
private def InN (a : A) (V : Set P) (n : ℕ) : X → Prop
  | X.fib b z => b = a ∧ z ∈ V
  | X.dot F d _ => lab F ∈ V ∧ On a d ∧ n ≤ d.1

/-- The basic neighbourhoods. -/
private def N (a : A) (V : Set P) (n : ℕ) : Set X := {x | InN a V n x}

private theorem fib_mem_N {a b : A} {V : Set P} {n : ℕ} {z : P} :
    X.fib b z ∈ N a V n ↔ b = a ∧ z ∈ V := Iff.rfl

private theorem dot_mem_N {a : A} {V : Set P} {n : ℕ} {F : Finset A} {d : D}
    {h : ∃ a ∈ F, On a d} : X.dot F d h ∈ N a V n ↔ lab F ∈ V ∧ On a d ∧ n ≤ d.1 := Iff.rfl

private theorem isOpen_N (a : A) {V : Set P} (hV : IsOpen V) (n : ℕ) : IsOpen (N a V n) := by
  intro b z hbz
  obtain ⟨rfl, hz⟩ := fib_mem_N.mp hbz
  exact ⟨V, hV, hz, fun w hw ↦ fib_mem_N.mpr ⟨rfl, hw⟩, n,
    fun F d h hF hd hm ↦ dot_mem_N.mpr ⟨hF, hd, hm⟩⟩

private theorem exists_N {U : Set X} (hU : IsOpen U) {a : A} {z : P} (hz : X.fib a z ∈ U) :
    ∃ V : Set P, IsOpen V ∧ z ∈ V ∧ ∃ n, N a V n ⊆ U := by
  obtain ⟨V, hV, hzV, h1, n, hn⟩ := hU a z hz
  refine ⟨V, hV, hzV, n, ?_⟩
  rintro (⟨b, w⟩ | ⟨F, d, h⟩) hx
  · obtain ⟨rfl, hw⟩ := fib_mem_N.mp hx
    exact h1 w hw
  · have hx := dot_mem_N.mp hx
    exact hn F d h hx.1 hx.2.1 hx.2.2

private theorem isOpen_dotX (F : Finset A) (d : D) (h : ∃ a ∈ F, On a d) :
    IsOpen {X.dot F d h} := by
  intro b z hz
  cases (show X.fib b z = X.dot F d h from hz)

/-- The map onto the space of sequences. -/
private def f : X → Y
  | X.fib a _ => Y.lim a
  | X.dot _ d _ => Y.dot d

/-- The map to Novák's space. -/
private noncomputable def g : X → P
  | X.fib _ z => z
  | X.dot F _ _ => lab F

private theorem continuous_f : Continuous f := by
  refine continuous_def.mpr fun U hU a z hz ↦ ?_
  obtain ⟨n, hn⟩ := isOpen_Y.mp hU a hz
  exact ⟨univ, isOpen_univ, trivial, fun _ _ ↦ hz, n, fun F d h _ hd hm ↦ hn d hd hm⟩

private theorem continuous_g : Continuous g := by
  refine continuous_def.mpr fun U hU a z hz ↦ ?_
  exact ⟨U, hU, hz, fun _ hw ↦ hw, 0, fun F d h hF _ _ ↦ hF⟩

private theorem surjective_f : Function.Surjective f := by
  rintro (d | a)
  · obtain ⟨a, ha⟩ := exists_on d
    exact ⟨X.dot {a} d ⟨a, Finset.mem_singleton_self a, ha⟩, rfl⟩
  · exact ⟨X.fib a (lab ∅), rfl⟩

private theorem isClosedMap_f : IsClosedMap f := by
  intro C hC
  refine isOpen_compl_iff.mp fun a ha ↦ ?_
  by_contra! hno
  choose d hd hn hdC using hno
  have hdC' (n : ℕ) : ∃ F h, X.dot F (d n) h ∈ C := by
    obtain ⟨x, hx, hxd⟩ := not_not.mp (hdC n)
    rcases x with ⟨b, z⟩ | ⟨F, e, h⟩
    · cases hxd
    · have : e = d n := by
        injection hxd
      subst this
      exact ⟨F, h, hx⟩
  choose F h hF using hdC'
  obtain ⟨z, -, hz⟩ := isCountablyCompact_iff_seq_clusterPt.mp
    (CountablyCompactSpace.isCountablyCompact_univ (E := P)) (fun n ↦ lab (F n))
    (Eventually.of_forall fun n ↦ mem_univ _)
  refine ha ⟨X.fib a z, ?_, rfl⟩
  by_contra hzC
  obtain ⟨V, hV, hzV, n, hVn⟩ := exists_N hC.isOpen_compl hzC
  have hfreq := (mapClusterPt_iff_frequently.mp hz V (hV.mem_nhds hzV)).and_eventually
    (eventually_ge_atTop n)
  obtain ⟨m, hm, hnm⟩ := hfreq.exists
  exact hVn (dot_mem_N (h := h m) |>.mpr ⟨hm, hd m, hnm.trans (hn m)⟩) (hF m)

/-- A branch of the copy with index `F`, with its limit, is compact. -/
private theorem isCompact_branch {F : Finset A} {a : A} (ha : a ∈ F) (S : Set D) :
    IsCompact (insert (X.fib a (lab F))
      (range fun d : {d // On a d ∧ d ∈ S} ↦ X.dot F d.val ⟨a, ha, d.property.1⟩)) := by
  refine Tendsto.isCompact_insert_range_of_cofinite ?_
  rw [tendsto_nhds]
  intro U hU hz
  obtain ⟨V, hV, hzV, n, hVn⟩ := exists_N hU hz
  refine (((finite_on a n).preimage Subtype.val_injective.injOn)).subset fun d hd ↦ ?_
  refine ⟨d.property.1, ?_⟩
  by_contra hlt
  exact hd (hVn (dot_mem_N.mpr ⟨hzV, d.property.1, (not_le.mp hlt).le⟩))

private theorem isCompactCoveringMap_f : IsCompactCoveringMap f := by
  refine ⟨continuous_f, surjective_f, fun K hK ↦ ?_⟩
  obtain ⟨F, hF, hfin⟩ := compact_Y hK
  let S : Set D := {d | Y.dot d ∈ K}
  let R : Set Y := Y.dot '' {d | Y.dot d ∈ K ∧ ∀ a ∈ F, ¬ On a d}
  obtain ⟨T, hTR⟩ : ∃ T : Set X, T.Finite ∧ f '' T = R := by
    choose x hx using surjective_f
    exact ⟨x '' R, (hfin.image _).image x, by
      rw [image_image]
      simp only [hx, image_id']⟩
  refine ⟨(⋃ a : F, insert (X.fib a.val (lab F))
    (range fun d : {d // On a.val d ∧ d ∈ S} ↦
      X.dot F d.val ⟨a.val, a.property, d.property.1⟩)) ∪ T,
    (isCompact_iUnion fun a ↦ isCompact_branch a.property S).union hTR.1.isCompact, ?_⟩
  rw [image_union, hTR.2]
  refine Subset.antisymm (union_subset ?_ ?_) ?_
  · rintro _ ⟨x, hx, rfl⟩
    obtain ⟨a, rfl | ⟨d, rfl⟩⟩ := mem_iUnion.mp hx
    · exact (hF a).mpr a.property
    · exact d.property.2
  · rintro _ ⟨d, hd, rfl⟩
    exact hd.1
  · rintro (d | a) h
    · by_cases hd : ∃ a ∈ F, On a d
      · obtain ⟨a, ha, had⟩ := hd
        exact Or.inl ⟨X.dot F d ⟨a, ha, had⟩,
          mem_iUnion.mpr ⟨⟨a, ha⟩, Or.inr ⟨⟨d, had, h⟩, rfl⟩⟩, rfl⟩
      · push Not at hd
        exact Or.inr ⟨d, ⟨h, hd⟩, rfl⟩
    · exact Or.inl ⟨X.fib a (lab F), mem_iUnion.mpr ⟨⟨a, (hF a).mp h⟩, Or.inl rfl⟩, rfl⟩

/-- The infinite members of the network. -/
private def T (F : Finset A) (a : A) (n : ℕ) : Set X :=
  {x | x = X.fib a (lab F) ∨ ∃ d h, x = X.dot F d h ∧ On a d ∧ n ≤ d.1}

/-- The network. -/
private def net : Set (Set X) :=
  range (fun x : X ↦ {x}) ∪ {S | ∃ F, ∃ a ∈ F, ∃ n, S = T F a n}

private theorem net_pointCountable : IsPointCountableSet net := by
  have key (x : X) (F : Finset A) (hF : ∀ G b n, x ∈ T G b n → G = F) :
      {S ∈ net | x ∈ S}.Countable := by
    refine ((countable_singleton {x}).union (F.countable_toSet.biUnion
      (t := fun a _ ↦ range (T F a)) fun a _ ↦ countable_range _)).mono ?_
    rintro S ⟨⟨y, rfl⟩ | ⟨G, a, ha, n, rfl⟩, hx⟩
    · exact Or.inl (congrArg _ (show x = y from hx).symm)
    · obtain rfl := hF G a n hx
      exact Or.inr (mem_biUnion ha ⟨n, rfl⟩)
  rintro (⟨a, z⟩ | ⟨F, d, h⟩)
  · by_cases hz : ∃ F, lab F = z
    · obtain ⟨F, rfl⟩ := hz
      refine key _ F ?_
      rintro G b n (h | ⟨d, h, h', -⟩)
      · injection h with _ h
        exact lab_injective h.symm
      · cases h'
    · refine key _ ∅ ?_
      rintro G b n (h | ⟨d, h, h', -⟩)
      · injection h with _ h
        exact absurd ⟨G, h.symm⟩ hz
      · cases h'
  · refine key _ F ?_
    rintro G b n (h' | ⟨e, h1, h', -⟩)
    · cases h'
    · injection h' with h' _
      exact h'.symm

private theorem net_kNetwork : IsKNetworkFamily net := by
  intro C W hC hW hCW
  have hgC : (g '' C).Finite :=
    NovakSpace.anticompactSpace.finite_of_isCompact _ (hC.image continuous_g)
  -- it is enough to find the finite families locally
  let good (S : Set X) : Prop := ∃ G : Finset (Set X), (∀ A ∈ G, A ∈ net) ∧
    S ∩ C ⊆ (⋃ A ∈ G, A) ∧ (⋃ A ∈ G, A) ⊆ W
  suffices h : good C by
    obtain ⟨G, h1, h2, h3⟩ := h
    exact ⟨G, h1, (inter_self C).symm.subset.trans h2, h3⟩
  classical
  refine hC.induction_on (p := good) ⟨∅, by simp⟩ ?_ ?_ ?_
  · rintro S S' h ⟨G, h1, h2, h3⟩
    exact ⟨G, h1, (inter_subset_inter_left C h).trans h2, h3⟩
  · rintro S S' ⟨G, h1, h2, h3⟩ ⟨G', h1', h2', h3'⟩
    refine ⟨G ∪ G', fun A hA ↦ (Finset.mem_union.mp hA).elim (h1 A) (h1' A), ?_, ?_⟩
    · rw [Finset.set_biUnion_union, union_inter_distrib_right]
      exact union_subset_union h2 h2'
    · rw [Finset.set_biUnion_union]
      exact union_subset h3 h3'
  · intro x hx
    have hsing (x : X) : {x} ∈ net := Or.inl ⟨x, rfl⟩
    rcases x with ⟨a, z⟩ | ⟨F, d, h⟩
    · obtain ⟨V, hV, hzV, n, hVn⟩ := exists_N hW (hCW hx)
      let V' := V ∩ (g '' C \ {z})ᶜ
      have hV' : IsOpen V' := hV.inter (hgC.subset sdiff_subset).isClosed.isOpen_compl
      have hzV' : z ∈ V' := ⟨hzV, fun h ↦ h.2 rfl⟩
      have hNW (m : ℕ) (hm : n ≤ m) : N a V' m ⊆ W := by
        refine Subset.trans ?_ hVn
        rintro (⟨b, w⟩ | ⟨F, d, h⟩) hx
        · have hx := fib_mem_N.mp hx
          exact fib_mem_N.mpr ⟨hx.1, hx.2.1⟩
        · have hx := dot_mem_N.mp hx
          exact dot_mem_N.mpr ⟨hx.1.1, hx.2.1, hm.trans hx.2.2⟩
      have hg (m : ℕ) (x : X) (hx : x ∈ N a V' m ∩ C) : g x = z := by
        have h1 : g x ∈ V' := by
          rcases x with ⟨b, w⟩ | ⟨F, d, h⟩
          · exact (fib_mem_N.mp hx.1).2
          · exact (dot_mem_N.mp hx.1).1
        by_contra hne
        exact h1.2 ⟨mem_image_of_mem g hx.2, hne⟩
      by_cases hF : ∃ F, a ∈ F ∧ lab F = z
      · obtain ⟨F, haF, rfl⟩ := hF
        refine ⟨N a V' n, mem_nhdsWithin_of_mem_nhds
          ((isOpen_N a hV' n).mem_nhds (fib_mem_N.mpr ⟨rfl, hzV'⟩)), {T F a n}, ?_, ?_, ?_⟩
        · intro S hS
          rw [Finset.mem_singleton.mp hS]
          exact Or.inr ⟨F, a, haF, n, rfl⟩
        · rw [Finset.set_biUnion_singleton]
          rintro x hx
          have hgx := hg n x hx
          rcases x with ⟨b, w⟩ | ⟨G, d, h⟩
          · obtain ⟨rfl, -⟩ := fib_mem_N.mp hx.1
            exact Or.inl (congrArg _ hgx)
          · obtain rfl := lab_injective hgx
            exact Or.inr ⟨d, h, rfl, (dot_mem_N.mp hx.1).2⟩
        · rw [Finset.set_biUnion_singleton]
          refine Subset.trans ?_ (hNW n le_rfl)
          rintro x (rfl | ⟨d, h, rfl, h1, h2⟩)
          · exact fib_mem_N.mpr ⟨rfl, hzV'⟩
          · exact dot_mem_N.mpr ⟨hzV', h1, h2⟩
      · obtain ⟨m, hm⟩ : ∃ m, ∀ F d, lab F = z → (∃ b ∈ F, On b d) → On a d → d.1 ≤ m := by
          by_cases hz : ∃ F, lab F = z
          · obtain ⟨F, rfl⟩ := hz
            have h1 (b : A) : ∃ m, b ∈ F → ∀ d, On b d → On a d → d.1 ≤ m := by
              by_cases hb : b ∈ F
              · have hba : b ≠ a := fun h ↦ hF ⟨F, h ▸ hb, rfl⟩
                obtain ⟨m, hm⟩ := exists_bound hba
                exact ⟨m, fun _ ↦ hm⟩
              · exact ⟨0, fun h ↦ absurd h hb⟩
            choose m hm using h1
            refine ⟨F.sup m, ?_⟩
            rintro G d hG ⟨b, hb, hbd⟩ had
            rw [lab_injective hG] at hb
            exact (hm b hb d hbd had).trans (Finset.le_sup hb)
          · exact ⟨0, fun F d h ↦ absurd ⟨F, h⟩ hz⟩
        refine ⟨N a V' (max n (m + 1)), mem_nhdsWithin_of_mem_nhds
          ((isOpen_N a hV' _).mem_nhds (fib_mem_N.mpr ⟨rfl, hzV'⟩)), {{X.fib a z}}, ?_, ?_, ?_⟩
        · intro S hS
          rw [Finset.mem_singleton.mp hS]
          exact hsing _
        · rw [Finset.set_biUnion_singleton]
          rintro x hx
          have hgx := hg _ x hx
          rcases x with ⟨b, w⟩ | ⟨G, d, h⟩
          · obtain ⟨rfl, -⟩ := fib_mem_N.mp hx.1
            exact congrArg _ hgx
          · have hd := (dot_mem_N.mp hx.1).2
            have h1 := hm G d hgx h hd.1
            have h2 := (le_max_right n (m + 1)).trans hd.2
            omega
        · rw [Finset.set_biUnion_singleton]
          exact singleton_subset_iff.mpr (hCW hx)
    · refine ⟨{X.dot F d h}, mem_nhdsWithin_of_mem_nhds ((isOpen_dotX F d h).mem_nhds rfl),
        {{X.dot F d h}}, ?_, ?_, ?_⟩
      · intro S hS
        rw [Finset.mem_singleton.mp hS]
        exact hsing _
      · rw [Finset.set_biUnion_singleton]
        exact inter_subset_left
      · rw [Finset.set_biUnion_singleton]
        exact singleton_subset_iff.mpr (hCW hx)

/-- **TBE-OP-4370**, answered in the negative: a compact-covering closed map can send a space with
a point-countable `k`-network onto a space without one, although all compact subsets of the image
are metrizable. -/
public theorem op4370 : ¬ LinZhangClosedCompactCoveringImagePointCountableKNetwork := by
  intro h
  obtain ⟨Q, h1, h2⟩ := h X Y f isCompactCoveringMap_f isClosedMap_f
    ⟨net, net_pointCountable, net_kNetwork⟩ fun K hK ↦ metrizable_compact hK
  exact no_network Q h1 h2

end TopologyByExample.OpenProblems.Resolved.BranchCovering
