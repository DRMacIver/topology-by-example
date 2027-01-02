/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SplitTree

/-!
# Long sequences from a tower and a filtration of the reals

The separation property concerns infinite subsets available before a specified
cut. Only the individual subsets witnessing visits to neighborhoods need to
be available by that cut.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Filter Function Set Topology

namespace TopologyByExample.OpenProblems.CondensedTopology.OpenSplit

open Sapirovskii

variable {ι I X : Type} [LinearOrder ι] [LinearOrder I] [TopologicalSpace X]

/-- A point of small relative π-character exists in every nonempty closed subset. -/
def SmallPi (κ : Cardinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F → F.Nonempty →
    ∃ x : F, ∃ B : Set (Set F), IsLocalPiBase x B ∧ #B < κ

/-- Traces of the cofinite filter on an infinite subset of the integers. -/
def tailFilter (A : Set ℕ) := (atTop : Filter ℕ) ⊓ 𝓟 A

/-- Cluster points of the terms with indices in a specified set. -/
def limits (e : ℕ → X) (A : Set ℕ) : Set X := {x | MapClusterPt x (tailFilter A) e}

private theorem visits {A : Set ℕ} {e : ℕ → X} {x : X} (h : x ∈ limits e A)
    {V : Set X} (hv : V ∈ 𝓝 x) : ∃ᶠ n in atTop, n ∈ A ∧ e n ∈ V :=
  (mapClusterPt_iff_frequently.1 h V hv).of_inf_principal

private theorem limits_subset {A : Set ℕ} {e : ℕ → X} {F : Set X}
    (hf : IsClosed F) (he : ∀ n ∈ A, e n ∈ F) : limits e A ⊆ F := by
  intro x hx
  by_contra hn
  obtain ⟨n, ha, ho⟩ := (visits hx (hf.isOpen_compl.mem_nhds hn)).exists
  exact ho (he n ha)

/-- A family of infinite witnesses for all neighborhoods. -/
def Witnesses (e : ℕ → X) (S : Set ℕ) (x : X) (D : Set (Set ℕ)) : Prop :=
  ∀ U : Set X, IsOpen U → x ∈ U →
    ∃ A ∈ D, A.Infinite ∧ A ⊆ S ∧ A ⊆ e ⁻¹' U

variable [CompactSpace X]

private theorem limits_nonempty (e : ℕ → X) {A : Set ℕ} (ha : A.Infinite) :
    (limits e A).Nonempty := by
  have : (tailFilter A).NeBot := by
    rw [tailFilter, ← Nat.cofinite_eq_atTop]
    exact cofinite_inf_principal_neBot_iff.2 ha
  exact exists_clusterPt_of_compactSpace (map e (tailFilter A))

private theorem limits_pair (hn : ¬ HasNontrivialConvergentSequence X)
    {e : ℕ → X} (he : Injective e) {A : Set ℕ} (ha : A.Infinite) :
    ∃ x ∈ limits e A, ∃ y ∈ limits e A, x ≠ y := by
  obtain ⟨x, hx⟩ := limits_nonempty e ha
  refine ⟨x, hx, ?_⟩
  by_contra! h
  have ht : Tendsto e (tailFilter A) (𝓝 x) :=
    isCompact_univ.le_nhds_of_unique_clusterPt univ_mem fun y _ hy ↦ (h y hy).symm
  let f := ha.natEmbedding A
  have hi : Injective fun n ↦ (f n).val := Subtype.val_injective.comp f.injective
  refine hn ⟨_, x, he.comp hi, ht.comp (tendsto_inf.2 ⟨?_, ?_⟩)⟩
  · rw [← Nat.cofinite_eq_atTop]
    exact hi.tendsto_cofinite
  · exact tendsto_principal.2 (.of_forall fun n ↦ (f n).property)

/-- At a suitable cluster point, all neighborhoods can be witnessed using
fewer than κ sets. The witnesses are finite truncations of visits to open sets. -/
theorem exists_witnesses [T2Space X] {κ : Cardinal.{0}} (hk : ℵ₀ < κ)
    (hp : SmallPi κ X) (e : ℕ → X) {A : Set ℕ} (ha : A.Infinite) :
    ∃ x ∈ limits e A, ∃ D : Set (Set ℕ), #D < κ ∧ Witnesses e A x D := by
  let H := limits e A
  have hc : IsClosed H := isClosed_setOfPred_clusterPt
  obtain ⟨x, B, hb, hs⟩ := hp H hc (limits_nonempty e ha)
  have step (b : B) : ∃ V : Set X, IsOpen V ∧ (V ∩ H).Nonempty ∧
      ∀ y : H, y.val ∈ closure V → y ∈ b.val := by
    obtain ⟨ho, y, hy⟩ := hb.1 b.val b.property
    obtain ⟨W, hw, heq⟩ := isOpen_induced_iff.1 ho
    rw [← heq] at hy ⊢
    obtain ⟨T, ht, htc, htw⟩ := exists_mem_nhds_isClosed_subset (hw.mem_nhds hy)
    refine ⟨interior T, isOpen_interior, ⟨y.val, mem_interior_iff_mem_nhds.2 ht, y.property⟩,
      fun z hz ↦ htw (closure_minimal interior_subset htc hz)⟩
  choose V ho hv hsub using step
  let d (p : B × ℕ) := {n | n ∈ A ∧ e n ∈ V p.1 ∧ p.2 ≤ n}
  refine ⟨x.val, x.property, range d, mk_range_le.trans_lt ?_, ?_⟩
  · rw [mk_prod, lift_id, lift_id, mk_nat]
    exact mul_lt_of_lt hk.le hs hk
  intro U hU hx
  obtain ⟨b, hB, hbu⟩ := hb.2 (Subtype.val ⁻¹' U) (hU.preimage continuous_subtypeVal) hx
  let i : B := ⟨b, hB⟩
  have htail : ∀ᶠ n in tailFilter A, e n ∈ V i → e n ∈ U := by
    by_contra h
    have hf : ∃ᶠ n in tailFilter A, e n ∈ closure (V i) ∩ Uᶜ := by
      apply (not_eventually.1 h).mono
      intro n hn
      obtain ⟨h1, h2⟩ := not_imp.1 hn
      exact ⟨subset_closure h1, h2⟩
    obtain ⟨y, ⟨hy, hny⟩, hcl⟩ :=
      (isClosed_closure.inter hU.isClosed_compl).isCompact.exists_mapClusterPt_of_frequently hf
    exact hny (hbu (hsub i ⟨y, hcl⟩ hy))
  obtain ⟨m, hm⟩ := eventually_atTop.1 (eventually_inf_principal.1 htail)
  refine ⟨d (i, m), ⟨(i, m), rfl⟩, ?_, fun _ h ↦ h.1, fun n h ↦ hm n h.2.2 h.1 h.2.1⟩
  obtain ⟨y, hyv, hyh⟩ := hv i
  exact Nat.frequently_atTop_iff_infinite.1
    (((visits hyh ((ho i).mem_nhds hyv)).and_eventually
      (eventually_ge_atTop m)).mono fun _ h ↦ ⟨h.1.1, h.1.2, h.2⟩)

/-- An old infinite subset of the specified term lies inside the given real.
The cut consists of all stages strictly below the supremum of the chosen indices. -/
def OldWitness (S : ι → Set ℕ) (old : ι → Set (Set ℕ)) (a : I → ι)
    (E : Set ℕ) (i : I) : Prop :=
  ∃ A : Set ℕ, (∃ j, A ∈ old (a j)) ∧ A.Infinite ∧ A ⊆ S (a i) ∧ A ⊆ E

/-- The tower decisions, the filtration of subsets of the integers and the
restriction on separation across cuts of uncountable cofinality. -/
structure Tower (ι : Type) [LinearOrder ι] where
  /-- The tower sets. -/
  S : ι → Set ℕ
  /-- The subsets of the integers available by a given stage. -/
  old : ι → Set (Set ℕ)
  /-- The tower sets are infinite. -/
  infinite : ∀ i, (S i).Infinite
  /-- Every real is eventually decided in the same direction by all later terms. -/
  decides : ∀ E : Set ℕ, ∃ b, (∀ j ≥ b, E ∈ tailFilter (S j)) ∨
    (∀ j ≥ b, Eᶜ ∈ tailFilter (S j))
  /-- The filtration increases. -/
  mono : Monotone old
  /-- Every real appears at some stage. -/
  capture : ∀ A, ∃ i, A ∈ old i
  /-- Old infinite subsets on the two sides cannot both occur cofinally. -/
  separation : ∀ {I : Type} [LinearOrder I] [WellFoundedLT I],
    IsRegularIndex I → #I < #ι → ∀ a : I → ι, StrictMono a → ∀ E : Set ℕ,
      (∃ᶠ i in atTop, OldWitness S old a E i) →
      ¬ (∃ᶠ i in atTop, OldWitness S old a Eᶜ i)

variable [T2Space X]

private theorem select_away (hi : IsRegularIndex ι) (T : Tower ι)
    (hp : SmallPi (#ι) X) (e : ℕ → X)
    {a b : ι} {x : X} (hx : x ∈ limits e (T.S a)) {U : Set X} (hu : IsOpen U) (hxu : x ∈ U)
    (avoid : ∀ j ≥ b, ∀ᶠ n in tailFilter (T.S j), e n ∉ U) :
    ∃ y ∈ limits e (T.S a), (∀ j ≥ b, y ∉ limits e (T.S j)) ∧
      ∃ D : Set (Set ℕ), #D < #ι ∧ Witnesses e (T.S a) y D := by
  obtain ⟨W, hw, hc, hsub⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hxu)
  obtain ⟨y, hy, D, hd, hwit⟩ :=
    exists_witnesses hi.aleph0_lt hp e (Nat.frequently_atTop_iff_infinite.1 (visits hx hw))
  have hyu : y ∈ U := hsub
    (limits_subset hc (fun _ h ↦ h.2) (A := {n | n ∈ T.S a ∧ e n ∈ W}) (e := e) hy)
  refine ⟨y, ?_, ?_, D, hd, ?_⟩
  · apply mapClusterPt_iff_frequently.2
    intro V hv
    exact frequently_inf_principal.2 ((visits hy hv).mono fun _ h ↦ ⟨h.1.1, h.2⟩)
  · exact fun j hj h ↦ (mapClusterPt_iff_frequently.1 h U (hu.mem_nhds hyu)) (avoid j hj)
  · intro V hv hyv
    obtain ⟨A, ha, hainf, has, hav⟩ := hwit V hv hyv
    exact ⟨A, ha, hainf, fun n hn ↦ (has hn).1, hav⟩

private theorem select (hi : IsRegularIndex ι) (T : Tower ι) (hp : SmallPi (#ι) X)
    (hn : ¬ HasNontrivialConvergentSequence X) {e : ℕ → X} (he : Injective e) (a : ι) :
    ∃ y ∈ limits e (T.S a), ∃ b ≥ a, (∀ j ≥ b, y ∉ limits e (T.S j)) ∧
      ∀ U : Set X, IsOpen U → y ∈ U →
        ∃ A ∈ T.old b, A.Infinite ∧ A ⊆ T.S a ∧ A ⊆ e ⁻¹' U := by
  obtain ⟨x, hx, y, hy, hne⟩ := limits_pair hn he (T.infinite a)
  obtain ⟨U, V, hu, hv, hxu, hyv, hdis⟩ := t2_separation hne
  obtain ⟨b, h⟩ := T.decides (e ⁻¹' U)
  have hsel : ∃ z ∈ limits e (T.S a), (∀ j ≥ b, z ∉ limits e (T.S j)) ∧
      ∃ D : Set (Set ℕ), #D < #ι ∧ Witnesses e (T.S a) z D := by
    rcases h with h | h
    · exact select_away hi T hp e hy hv hyv fun j hj ↦
        (eventually_mem_set.2 (h j hj)).mono fun _ h' ↦ disjoint_left.1 hdis h'
    exact select_away hi T hp e hx hu hxu h
  obtain ⟨z, hz, havoid, D, hd, hw⟩ := hsel
  choose t ht using fun A : D ↦ T.capture A.val
  obtain ⟨c, hc⟩ := hi.exists_gt_range hd t
  let d := max (max a b) c
  refine ⟨z, hz, d, (le_max_left a b).trans (le_max_left _ _), fun j hj ↦
    havoid j ((le_max_right a b).trans ((le_max_left _ _).trans hj)), ?_⟩
  intro W ho hzw
  obtain ⟨A, ha, hiA, hsA, hwA⟩ := hw W ho hzw
  exact ⟨A, T.mono ((hc ⟨A, ha⟩).le.trans (le_max_right _ _)) (ht ⟨A, ha⟩), hiA, hsA, hwA⟩

private theorem spaced [WellFoundedLT I] (hi : IsRegularIndex ι) (hr : IsRegularIndex I)
    (hs : #I < #ι) (b : ι → ι) (hb : ∀ a, a ≤ b a) :
    ∃ a : I → ι, StrictMono a ∧ ∀ i j, i < j → b (a i) < a j := by
  have step (j : I) (p : ∀ i, i < j → ι) : ∃ c, ∀ i (h : i < j), b (p i h) < c := by
    obtain ⟨c, hc⟩ := hi.exists_gt_range ((hr.mk_Iio_lt j).trans hs)
      (fun i : Iio j ↦ b (p i.val i.property))
    exact ⟨c, fun i h ↦ hc ⟨i, h⟩⟩
  let a : I → ι := wellFounded_lt.fix fun j p ↦ (step j p).choose
  have h (i j : I) (hij : i < j) : b (a i) < a j := by
    conv_rhs =>
      unfold a
      rw [WellFounded.fix_eq]
    exact (step j (fun k _ ↦ a k)).choose_spec i hij
  exact ⟨a, fun i j hij ↦ (hb _).trans_lt (h i j hij), h⟩

/-- Every regular uncountable length below the tower length occurs in
each infinite closed subset, provided the compactum has no ordinary
injective convergent sequence. -/
theorem Tower.long [WellFoundedLT I] (T : Tower ι) (hi : IsRegularIndex ι)
    (hp : SmallPi (#ι) X) (hn : ¬ HasNontrivialConvergentSequence X)
    (hr : IsRegularIndex I) (hs : #I < #ι) {F : Set X} (hc : IsClosed F) (hf : F.Infinite) :
    HasLongSequence I F := by
  let e : ℕ → X := fun n ↦ (hf.natEmbedding F n).val
  have he : Injective e := Subtype.val_injective.comp (hf.natEmbedding F).injective
  choose y hy b hb avoid hw using select hi T hp hn he
  obtain ⟨a, hmono, hsp⟩ := spaced hi hr hs b hb
  let u := y ∘ a
  have hits {U : Set X} (ho : IsOpen U) (i : I) (h : u i ∈ U) :
      OldWitness T.S T.old a (e ⁻¹' U) i := by
    obtain ⟨A, ha, hainf, hsub, hv⟩ := hw (a i) U ho h
    obtain ⟨j, hj⟩ := hr.exists_lt i
    exact ⟨A, ⟨j, T.mono (hsp i j hj).le ha⟩, hainf, hsub, hv⟩
  have hne (i j : I) (hij : i < j) : u i ≠ u j := by
    intro h
    have hm : u j ∈ limits e (T.S (a j)) := hy (a j)
    rw [← h] at hm
    exact avoid (a i) (a j) (hsp i j hij).le hm
  have := hr.nonempty
  obtain ⟨x, hx⟩ := exists_clusterPt_of_compactSpace (map u atTop)
  refine ⟨u, x, ?_, fun i ↦ limits_subset hc (fun n _ ↦ (hf.natEmbedding F n).property)
    (hy (a i)), isCompact_univ.le_nhds_of_unique_clusterPt univ_mem ?_⟩
  · exact fun {i j} h ↦ le_antisymm (le_of_not_gt fun h' ↦ hne j i h' h.symm)
      (le_of_not_gt fun h' ↦ hne i j h' h)
  intro z _ hz
  by_contra hzx
  obtain ⟨U, V, hu, hv, hzu, hxv, hdis⟩ := t2_separation hzx
  apply T.separation hr hs a hmono (e ⁻¹' U)
    ((mapClusterPt_iff_frequently.1 hz U (hu.mem_nhds hzu)).mono (hits hu))
  apply (mapClusterPt_iff_frequently.1 hx V (hv.mem_nhds hxv)).mono
  intro i h
  obtain ⟨A, ha, hiA, hsA, hvA⟩ := hits hv i h
  exact ⟨A, ha, hiA, hsA, fun n hn h' ↦ disjoint_left.1 hdis h' (hvA hn)⟩

/-- Under the product bound and the tower principle, a compactum of small
weight without convergent sequences must have a closed subspace of uniformly
large π-character. -/
theorem Tower.convergent [Infinite X] {Λ : ℕ → Type} [∀ n, LinearOrder (Λ n)]
    [∀ n, WellFoundedLT (Λ n)] (T : Tower ι) (hi : IsRegularIndex ι)
    (p : ProductBound (#ι) Λ) (hw : topWeight X ≤ #ι) (hp : SmallPi (#ι) X) :
    HasNontrivialConvergentSequence X := by
  by_contra hn
  exact hn (p.convergent hw fun n _ hf hiF ↦ T.long hi hp hn (p.regular n) (p.small n) hf hiF)

end TopologyByExample.OpenProblems.CondensedTopology.OpenSplit
