import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u v

/-- A topology on `Option X`: sets not containing `none` are open, and a set containing `none` is open
when its trace on `X` belongs to the filter `F`. -/
private abbrev testTopology {X : Type u} (F : Filter X) : TopologicalSpace (Option X) where
  IsOpen U := none ∈ U → Option.some ⁻¹' U ∈ F
  isOpen_univ := fun _ => by
    simp only [Set.preimage_univ]
    exact Filter.univ_mem
  isOpen_inter U V hU hV h := Filter.inter_mem (hU h.1) (hV h.2)
  isOpen_sUnion S hS h := by
    obtain ⟨U, hU, hn⟩ := Set.mem_sUnion.1 h
    exact Filter.mem_of_superset (hS U hU hn) (fun x hx => ⟨U, hU, hx⟩)

private theorem testTopology_isOpen_iff {X : Type u} {F : Filter X} {U : Set (Option X)} :
    IsOpen[testTopology F] U ↔ (none ∈ U → Option.some ⁻¹' U ∈ F) :=
  Iff.rfl

private theorem testSpace_t1 {X : Type u} (F : Filter X) (hF : ∀ x : X, ({x}ᶜ : Set X) ∈ F) :
    @T1Space (Option X) (testTopology F) := by
  let _inst : TopologicalSpace (Option X) := testTopology F
  refine ⟨fun y => ?_⟩
  refine isOpen_compl_iff.1 ?_
  refine (testTopology_isOpen_iff (F := F)).2 (fun h => ?_)
  rcases y with _ | x
  · exact (h (Set.mem_singleton _)).elim
  · have hpre : Option.some ⁻¹' ({some x}ᶜ : Set (Option X)) = ({x}ᶜ : Set X) := by
      ext z
      simp
    rw [hpre]
    exact hF x

private theorem testSpace_normal {X : Type u} (F : Filter X) (hF : ∀ x : X, ({x}ᶜ : Set X) ∈ F) :
    @IsNormalSpace (Option X) (testTopology F) := by
  let _inst : TopologicalSpace (Option X) := testTopology F
  unfold IsNormalSpace
  refine ⟨testSpace_t1 F hF, fun A B hA hB hAB => ?_⟩
  have hdisj : ∀ z, z ∈ A → z ∈ B → False := fun z h1 h2 => by
    have h3 : z ∈ A ∩ B := ⟨h1, h2⟩
    rw [hAB] at h3
    simp at h3
  by_cases hnB : (none : Option X) ∈ B
  · have hnA : (none : Option X) ∉ A := fun hnA => hdisj none hnA hnB
    have hAo : IsOpen A :=
      (testTopology_isOpen_iff (F := F)).2 (fun h => absurd h hnA)
    refine ⟨A, Aᶜ, hAo, hA.isOpen_compl, subset_rfl, fun b hb ha => hdisj b ha hb, ?_⟩
    exact Set.inter_compl_self A
  · have hBo : IsOpen B :=
      (testTopology_isOpen_iff (F := F)).2 (fun h => absurd h hnB)
    refine ⟨Bᶜ, B, hB.isOpen_compl, hBo, fun a ha hb => hdisj a ha hb, subset_rfl, ?_⟩
    exact Set.compl_inter_self B

/-- If the projection `X × Y → Y` is closed for every normal `Y`, then `X` is quasi-compact. -/
private theorem compactSpace_of_proj_closed_normal {X : Type u} [TopologicalSpace X]
    (h : ∀ (Y : Type u) [TopologicalSpace Y], Engelking.IsNormalSpace Y →
      IsClosedMap (Prod.snd : X × Y → Y)) :
    CompactSpace X := by
  rw [← isCompact_univ_iff, isCompact_iff_ultrafilter_le_nhds]
  intro f _
  by_contra hcon
  have hnc : ∀ x : X, ¬ (f : Filter X) ≤ 𝓝 x := fun x hx => hcon ⟨x, Set.mem_univ x, hx⟩
  have hT1 : ∀ x : X, ({x}ᶜ : Set X) ∈ (f : Filter X) := by
    intro x
    have hx := hnc x
    rw [Filter.le_def] at hx
    obtain ⟨s, hs⟩ := not_forall.1 hx
    obtain ⟨hs1, hsf⟩ := not_imp.1 hs
    obtain ⟨t, hts, _, hxt⟩ := mem_nhds_iff.1 hs1
    have htf : t ∉ (f : Filter X) := fun ht => hsf (Filter.mem_of_superset ht hts)
    have htc : tᶜ ∈ (f : Filter X) := (f.mem_or_compl_mem t).resolve_left htf
    refine Filter.mem_of_superset htc (fun y hy hyx => hy ?_)
    rw [Set.mem_singleton_iff.1 hyx]
    exact hxt
  let _inst : TopologicalSpace (Option X) := testTopology (f : Filter X)
  have hN : Engelking.IsNormalSpace (Option X) := testSpace_normal (f : Filter X) hT1
  have hclosed := h (Option X) hN
  have hmemD : ∀ x : X, ((x, some x) : X × Option X) ∈
      closure (Set.range fun y : X => ((y, some y) : X × Option X)) :=
    fun x => subset_closure ⟨x, rfl⟩
  have hsubset : Set.range (fun x : X => (some x : Option X)) ⊆
      Prod.snd '' closure (Set.range fun y : X => ((y, some y) : X × Option X)) := by
    rintro _ ⟨x, rfl⟩
    exact ⟨(x, some x), hmemD x, rfl⟩
  have hnone_cl : (none : Option X) ∈ closure (Set.range fun x : X => (some x : Option X)) := by
    rw [mem_closure_iff]
    intro U hU hnU
    have hpre : Option.some ⁻¹' U ∈ (f : Filter X) :=
      (testTopology_isOpen_iff (F := (f : Filter X))).1 hU hnU
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hpre
    exact ⟨some x, hx, Set.mem_range_self x⟩
  have hC := hclosed (closure (Set.range fun y : X => ((y, some y) : X × Option X)))
    isClosed_closure
  have hnone : (none : Option X) ∈
      Prod.snd '' closure (Set.range fun y : X => ((y, some y) : X × Option X)) :=
    closure_minimal hsubset hC hnone_cl
  obtain ⟨⟨x0, y⟩, hp, hpn⟩ := hnone
  change y = none at hpn
  subst hpn
  have hclaim : ∀ A ∈ (f : Filter X), x0 ∈ closure A := by
    intro A hA
    rw [mem_closure_iff]
    intro U hU hx0U
    have hV : IsOpen (insert (none : Option X) (Option.some '' A)) := by
      refine (testTopology_isOpen_iff (F := (f : Filter X))).2 (fun _ => ?_)
      refine Filter.mem_of_superset hA (fun a ha => ?_)
      exact Set.mem_insert_of_mem _ ⟨a, ha, rfl⟩
    have hW : IsOpen (U ×ˢ insert (none : Option X) (Option.some '' A)) := hU.prod hV
    have hmem : ((x0, none) : X × Option X) ∈ U ×ˢ insert (none : Option X) (Option.some '' A) :=
      ⟨hx0U, Set.mem_insert _ _⟩
    obtain ⟨p, hpW, hpD⟩ := mem_closure_iff.1 hp _ hW hmem
    obtain ⟨x, rfl⟩ := hpD
    obtain ⟨hxU, hsV⟩ := hpW
    have hsV' : some x = none ∨ ∃ a, a ∈ A ∧ some a = some x := hsV
    rcases hsV' with h1 | ⟨a, ha, hax⟩
    · exact absurd h1 (Option.some_ne_none x)
    · have hax' : a = x := Option.some.inj hax
      rw [hax'] at ha
      exact ⟨x, hxU, ha⟩
  have hconv : (f : Filter X) ≤ 𝓝 x0 := by
    rw [Filter.le_def]
    intro N hN
    by_contra hNf
    have hNc : Nᶜ ∈ (f : Filter X) := (f.mem_or_compl_mem N).resolve_left hNf
    obtain ⟨z, hzN, hzNc⟩ := (mem_closure_iff_nhds.1 (hclaim Nᶜ hNc)) N hN
    exact hzNc hzN
  exact hcon ⟨x0, Set.mem_univ x0, hconv⟩

/-- Engelking 3.1.D.quasi-compact-transfer. Theorem 3.1.1 without the Hausdorff clause: a topological
space is quasi-compact exactly when every indexed family of closed sets with the finite intersection
property has nonempty intersection. -/
theorem quasiCompact_iff_closed_fip_iInter_nonempty {X : Type u} [TopologicalSpace X] :
    CompactSpace X ↔ ∀ {S : Type u} (F : S → Set X), (∀ s, IsClosed (F s)) →
      FiniteIntersectionProperty F → (⋂ s, F s).Nonempty := by
  constructor
  · intro hc S F hF hfip
    have hst : ∀ u : Finset S, (univ ∩ ⋂ i ∈ u, F i).Nonempty := by
      intro u
      rw [univ_inter]
      rcases u.eq_empty_or_nonempty with rfl | hu
      · obtain ⟨s0⟩ := hfip.1
        obtain ⟨x, hx⟩ := hfip.2 {s0} (Finset.singleton_nonempty s0)
        exact ⟨x, by simp⟩
      · exact hfip.2 u hu
    have := IsCompact.inter_iInter_nonempty isCompact_univ F hF hst
    simpa using this
  · intro h
    exact compactSpace_iff_closed_fip.2 h

/-- Engelking 3.1.D.quasi-compact-transfer. Theorem 3.1.2 without the Hausdorff clause: every closed
subset of a quasi-compact space is quasi-compact. -/
theorem isCompact_of_isClosed_of_compactSpace {X : Type u} [TopologicalSpace X] [CompactSpace X]
    (F : Set X) (hF : IsClosed F) : IsCompact F :=
  hF.isCompact

/-- Engelking 3.1.D.quasi-compact-transfer. Theorem 3.1.3 (no change needed): for a quasi-compact
subset `A` and any open cover of `A` by a family of open sets, some finitely many members already
cover `A`. -/
theorem exists_finset_cover_of_isCompact_subset {X : Type u} [TopologicalSpace X]
    (A : Set X) (hA : IsCompact A) {S : Type v} (U : S → Set X) (hU : ∀ s, IsOpen (U s))
    (hcov : A ⊆ ⋃ s, U s) : ∃ T : Finset S, A ⊆ ⋃ s ∈ T, U s :=
  hA.elim_finite_subcover U hU hcov

/-- Engelking 3.1.D.quasi-compact-transfer. Corollary 3.1.4 without the Hausdorff clause: a finite union
of closed sets is quasi-compact if and only if each of the sets is quasi-compact. -/
theorem isCompact_iUnion_fin_iff' {X : Type u} [TopologicalSpace X] {k : ℕ}
    (F : Fin k → Set X) (hF : ∀ i, IsClosed (F i)) :
    IsCompact (⋃ i, F i) ↔ ∀ i, IsCompact (F i) := by
  constructor
  · intro h i
    exact h.of_isClosed_subset (hF i) (subset_iUnion F i)
  · intro h
    exact isCompact_iUnion h

/-- Engelking 3.1.D.quasi-compact-transfer. Corollary 3.1.5 without the Hausdorff clause: if an
intersection of closed sets lies in an open set `U`, and one of the closed sets is quasi-compact,
then finitely many of the closed sets already have intersection inside `U`. -/
theorem exists_finset_inter_subset_of_isCompact_member {X : Type u} [TopologicalSpace X]
    (U : Set X) (hU : IsOpen U) {S : Type v} (F : S → Set X) (hF : ∀ s, IsClosed (F s))
    (hc : ∃ s, IsCompact (F s)) (hsub : (⋂ s, F s) ⊆ U) :
    ∃ T : Finset S, (⋂ s ∈ T, F s) ⊆ U := by
  classical
  obtain ⟨s0, hs0⟩ := hc
  have hK : IsCompact (F s0 ∩ Uᶜ) := hs0.inter_right hU.isClosed_compl
  have hdisj : Disjoint (F s0 ∩ Uᶜ) (⋂ s, F s) :=
    Set.disjoint_left.2 fun x hx hxF => hx.2 (hsub hxF)
  obtain ⟨T, hT⟩ := hK.elim_finite_subfamily_closed F hF hdisj
  refine ⟨insert s0 T, fun x hx => ?_⟩
  by_contra hxU
  have hx0 : x ∈ F s0 := Set.mem_iInter₂.1 hx s0 (Finset.mem_insert_self _ _)
  have hxT : x ∈ ⋂ s ∈ T, F s :=
    Set.mem_iInter₂.2 (fun s hs => Set.mem_iInter₂.1 hx s (Finset.mem_insert_of_mem hs))
  exact Set.disjoint_left.1 hT ⟨hx0, hxU⟩ hxT

/-- Engelking 3.1.D.quasi-compact-transfer. The special case of Corollary 3.1.5 in which the whole space
is quasi-compact. -/
theorem exists_finset_inter_subset_of_compactSpace {X : Type u} [TopologicalSpace X] [CompactSpace X]
    (U : Set X) (hU : IsOpen U) {S : Type v} (F : S → Set X) (hF : ∀ s, IsClosed (F s))
    (hsub : (⋂ s, F s) ⊆ U) :
    ∃ T : Finset S, (⋂ s ∈ T, F s) ⊆ U := by
  have hK : IsCompact (Uᶜ) := hU.isClosed_compl.isCompact
  have hdisj : Disjoint Uᶜ (⋂ s, F s) := Set.disjoint_left.2 fun x hx hxF => hx (hsub hxF)
  obtain ⟨T, hT⟩ := hK.elim_finite_subfamily_closed F hF hdisj
  refine ⟨T, fun x hx => ?_⟩
  by_contra hxU
  exact Set.disjoint_left.1 hT hxU (Set.mem_iInter₂.2 fun s hs => Set.mem_iInter₂.1 hx s hs)

/-- Engelking 3.1.D.quasi-compact-transfer. Theorem 3.1.10 without the Hausdorff clause: a continuous
image of a quasi-compact space, onto a topological space, is quasi-compact. -/
theorem compactSpace_of_continuous_surjective {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X]
    (f : X → Y) (hf : Continuous f) (hsurj : Function.Surjective f) :
    CompactSpace Y := by
  have h : IsCompact (Set.range f) := isCompact_range hf
  rw [hsurj.range_eq] at h
  exact isCompact_univ_iff.1 h

/-- Engelking 3.1.D.quasi-compact-transfer. Theorem 3.1.16 (Kuratowski), first equivalence, without the
Hausdorff clause: a topological space is quasi-compact exactly when the projection `X × Y → Y` is closed
for every topological space `Y`. -/
theorem compactSpace_iff_prodSnd_isClosedMap {X : Type u} [TopologicalSpace X] :
    CompactSpace X ↔ ∀ (Y : Type u) [TopologicalSpace Y], IsClosedMap (Prod.snd : X × Y → Y) := by
  constructor
  · intro hc Y _
    exact isClosedMap_snd_of_compactSpace
  · intro h
    exact compactSpace_of_proj_closed_normal (fun Y _ _ => h Y)

/-- Engelking 3.1.D.quasi-compact-transfer. Theorem 3.1.16 (Kuratowski), second equivalence, without the
Hausdorff clause: a topological space is quasi-compact exactly when the projection `X × Y → Y` is closed
for every normal space `Y`. -/
theorem compactSpace_iff_prodSnd_isClosedMap_of_normal {X : Type u} [TopologicalSpace X] :
    CompactSpace X ↔ ∀ (Y : Type u) [TopologicalSpace Y], Engelking.IsNormalSpace Y →
      IsClosedMap (Prod.snd : X × Y → Y) := by
  constructor
  · intro hc Y _ _
    exact isClosedMap_snd_of_compactSpace
  · intro h
    exact compactSpace_of_proj_closed_normal h

/-- Index type for the net of an ultrafilter `U`: members of `U`, ordered by reverse inclusion. -/
private abbrev UltIdx {X : Type u} (U : Ultrafilter X) : Type u :=
  OrderDual {A : Set X // A ∈ U}

private def ultSet {X : Type u} {U : Ultrafilter X} (σ : ULift.{v} (UltIdx U)) : Set X :=
  (OrderDual.ofDual σ.down).1

private theorem ultSet_mem {X : Type u} {U : Ultrafilter X} (σ : ULift.{v} (UltIdx U)) :
    ultSet σ ∈ U :=
  (OrderDual.ofDual σ.down).2

private theorem ultSet_nonempty {X : Type u} {U : Ultrafilter X} (σ : ULift.{v} (UltIdx U)) :
    (ultSet σ).Nonempty :=
  Ultrafilter.nonempty_of_mem (ultSet_mem σ)

private instance ultIdx_isDirected {X : Type u} {U : Ultrafilter X} :
    IsDirected (ULift.{v} (UltIdx U)) (· ≤ ·) where
  directed a b :=
    ⟨ULift.up (OrderDual.toDual ⟨ultSet a ∩ ultSet b, Filter.inter_mem (ultSet_mem a) (ultSet_mem b)⟩),
      Set.inter_subset_left, Set.inter_subset_right⟩

private noncomputable def ultNet {X : Type u} (U : Ultrafilter X) : Net.{u, max u v} X where
  Idx := ULift.{v} (UltIdx U)
  pt σ := (ultSet_nonempty σ).some
  nonempty := ⟨ULift.up (OrderDual.toDual ⟨univ, Filter.univ_mem⟩)⟩

private theorem ultrafilter_le_nhds_of_isCluster {X : Type u} [TopologicalSpace X]
    (U : Ultrafilter X) (x : X) (hx : (ultNet.{u, v} U).IsCluster x) :
    (U : Filter X) ≤ 𝓝 x := by
  have hopen : ∀ O : Set X, IsOpen O → x ∈ O → O ∈ U := by
    intro O hO hxO
    by_contra hnot
    have hc : Oᶜ ∈ U := Ultrafilter.compl_mem_iff_notMem.2 hnot
    obtain ⟨σ, hσ, hpt⟩ := hx O ⟨hO, hxO⟩ (ULift.up (OrderDual.toDual ⟨Oᶜ, hc⟩))
    have hsub : ultSet σ ⊆ Oᶜ := hσ
    exact hsub (ultSet_nonempty σ).some_mem hpt
  intro V hV
  obtain ⟨O, hOV, hOo, hxO⟩ := mem_nhds_iff.1 hV
  exact Filter.mem_of_superset (hopen O hOo hxO) hOV

/-- Engelking 3.1.D.quasi-compact-transfer. Theorem 3.1.23 without the Hausdorff clause: a topological
space is quasi-compact exactly when every net in it has a cluster point. The index sets of the nets range
over `Type (max u v)` (see D5). -/
theorem compactSpace_iff_net_has_isCluster {X : Type u} [TopologicalSpace X] :
    CompactSpace X ↔ ∀ S : Net.{u, max u v} X, ∃ x : X, S.IsCluster x := by
  constructor
  · intro hc S
    obtain ⟨x, hx⟩ := exists_clusterPt_of_compactSpace (Filter.map S.pt Filter.atTop)
    exact ⟨x, Net.isCluster_iff_mapClusterPt.2 hx⟩
  · intro h
    refine isCompact_univ_iff.1 (isCompact_iff_ultrafilter_le_nhds.2 fun U _ => ?_)
    obtain ⟨x, hx⟩ := h (ultNet U)
    exact ⟨x, mem_univ x, ultrafilter_le_nhds_of_isCluster U x hx⟩

/-- Engelking 3.1.D.quasi-compact-transfer. Theorem 3.1.24 without the Hausdorff clause: a topological
space is quasi-compact exactly when every filter on it has a cluster point. -/
theorem compactSpace_iff_filter_has_cluster {X : Type u} [TopologicalSpace X] :
    CompactSpace X ↔ ∀ F : Set (Set X), IsEFilter F → ∃ x : X, IsFilterCluster F x := by
  constructor
  · intro hc F hF
    obtain ⟨f, hfne, rfl⟩ := isEFilter_iff.1 hF
    have : f.NeBot := hfne
    obtain ⟨x, hx⟩ := exists_clusterPt_of_compactSpace f
    exact ⟨x, (isFilterCluster_setOf_mem_iff f).2 hx⟩
  · intro h
    refine isCompact_univ_iff.1 (isCompact_iff_ultrafilter_le_nhds.2 fun U _ => ?_)
    obtain ⟨x, hx⟩ := h {A | A ∈ (U : Filter X)} (isEFilter_setOf_mem _)
    exact ⟨x, mem_univ x, Ultrafilter.clusterPt_iff.1 ((isFilterCluster_setOf_mem_iff _).1 hx)⟩

/-- Engelking 3.1.D.quasi-compact-transfer. Theorem 3.2.3 without the Hausdorff clause: a topological sum
of nonempty spaces is quasi-compact exactly when every summand is quasi-compact and the index set is
finite. -/
theorem compactSpace_sigma_iff {S : Type v} (X : S → Type u) [∀ s, TopologicalSpace (X s)]
    (hne : ∀ s, Nonempty (X s)) :
    CompactSpace (Sigma X) ↔ (∀ s, CompactSpace (X s)) ∧ Finite S := by
  constructor
  · intro hc
    obtain ⟨T, hT⟩ := (isCompact_univ (X := Sigma X)).elim_finite_subcover
      (fun s : S => range (Sigma.mk s : X s → Sigma X)) (fun s => isOpen_range_sigmaMk)
      (fun p _ => Set.mem_iUnion.2 ⟨p.1, ⟨p.2, rfl⟩⟩)
    have hfin : Finite S := by
      refine Set.finite_univ_iff.1 (T.finite_toSet.subset fun s _ => ?_)
      obtain ⟨p⟩ := hne s
      have hp : (⟨s, p⟩ : Sigma X) ∈ ⋃ t ∈ T, range (Sigma.mk t : X t → Sigma X) :=
        hT (mem_univ _)
      obtain ⟨t, ht, q, hq⟩ := Set.mem_iUnion₂.1 hp
      have hts : t = s := congrArg Sigma.fst hq
      exact Finset.mem_coe.2 (hts ▸ ht)
    refine ⟨fun s => ?_, hfin⟩
    have hk : IsCompact (range (Sigma.mk s : X s → Sigma X)) :=
      (isClopen_range_sigmaMk (i := s)).isClosed.isCompact
    have hemb : Topology.IsEmbedding (Sigma.mk s : X s → Sigma X) :=
      Topology.IsEmbedding.sigmaMk
    exact isCompact_univ_iff.1 (hemb.isCompact_iff.2 (by rwa [Set.image_univ]))
  · rintro ⟨hX, hS⟩
    have : Finite S := hS
    have : ∀ s, CompactSpace (X s) := hX
    infer_instance

/-- Engelking 3.1.D.quasi-compact-transfer. Theorem 3.2.4 (Tychonoff) without the Hausdorff clause: a
product of nonempty spaces is quasi-compact exactly when every factor is quasi-compact. -/
theorem compactSpace_pi_iff {S : Type v} (X : S → Type u) [∀ s, TopologicalSpace (X s)]
    (hne : ∀ s, Nonempty (X s)) :
    CompactSpace (∀ s, X s) ↔ ∀ s, CompactSpace (X s) := by
  classical
  constructor
  · intro hc s
    have hsurj : Function.Surjective (fun f : ∀ t, X t => f s) := fun x =>
      ⟨Function.update (fun t => (hne t).some) s x, by simp⟩
    exact compactSpace_of_continuous_surjective (fun f : ∀ t, X t => f s)
      (continuous_apply s) hsurj
  · intro h
    have : ∀ s, CompactSpace (X s) := h
    infer_instance

/-! ### Wallace's theorem (3.2.10) -/

/-- Finite-coordinate tube step. For a finite set `I` of coordinates, the set `K` consisting of
`A s` on `I` and the single points `x0 s` off `I` is compact; any open set containing it contains a
box whose sides are open and equal the whole space off a finite set of coordinates. The induction
adds one coordinate at a time, using the two-factor tube lemma on `X t × ∏ X`. -/
private theorem finite_box_inside_open {S : Type v} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] [DecidableEq S]
    (A : ∀ s, Set (X s)) (hA : ∀ s, IsCompact (A s)) (x0 : ∀ s, X s) :
    ∀ (I : Finset S) (O : Set (∀ s, X s)), IsOpen O →
      Set.pi univ (fun s => if s ∈ I then A s else {x0 s}) ⊆ O →
      ∃ U : ∀ s, Set (X s), (∀ s, IsOpen (U s)) ∧
        (∀ s, (if s ∈ I then A s else {x0 s}) ⊆ U s) ∧
        {s | U s ≠ univ}.Finite ∧ Set.pi univ U ⊆ O := by
  intro I
  induction I using Finset.induction_on with
  | empty =>
    intro O hO hsub
    have hx0 : x0 ∈ O := hsub (by simp)
    obtain ⟨J, u, hu, hJO⟩ := isOpen_pi_iff.1 hO x0 hx0
    refine ⟨fun s => if s ∈ J then u s else univ, ?_, ?_, ?_, ?_⟩
    · intro s
      by_cases hs : s ∈ J
      · simp only [hs, ite_true]; exact (hu s hs).1
      · simp only [hs, ite_false]; exact isOpen_univ
    · intro s
      by_cases hs : s ∈ J
      · simp only [Finset.notMem_empty, ite_false, hs, ite_true, singleton_subset_iff]
        exact (hu s hs).2
      · simp [hs]
    · refine J.finite_toSet.subset (fun s hs => ?_)
      by_contra h
      have h' : s ∉ J := fun hJ => h (Finset.mem_coe.2 hJ)
      exact hs (by simp [h'])
    · intro y hy
      apply hJO
      intro s hs
      have hsJ : s ∈ J := Finset.mem_coe.1 hs
      simpa [hsJ] using hy s
  | @insert t I ht ih =>
    intro O hO hsub
    have hn : IsOpen ((fun p : X t × (∀ s, X s) => Function.update p.2 t p.1) ⁻¹' O) :=
      (continuous_snd.update t continuous_fst).isOpen_preimage O hO
    have hK : IsCompact (Set.pi univ (fun s => if s ∈ I then A s else {x0 s})) := by
      apply isCompact_univ_pi
      intro s
      by_cases hs : s ∈ I
      · simp only [hs, ite_true]; exact hA s
      · simp only [hs, ite_false]; exact isCompact_singleton
    have hp : A t ×ˢ Set.pi univ (fun s => if s ∈ I then A s else {x0 s}) ⊆
        (fun p : X t × (∀ s, X s) => Function.update p.2 t p.1) ⁻¹' O := by
      rintro ⟨a, y⟩ ⟨ha, hy⟩
      show Function.update y t a ∈ O
      apply hsub
      refine Set.mem_univ_pi.2 (fun s => ?_)
      by_cases hst : s = t
      · subst hst
        simp [ha]
      · have h1 := Set.mem_univ_pi.1 hy s
        have hmem : s ∈ insert t I ↔ s ∈ I := by
          simp [Finset.mem_insert, hst]
        simp only [Function.update_of_ne hst]
        simp only [hmem]
        exact h1
    obtain ⟨u, v, hu, hv, hAu, hKv, huv⟩ := generalized_tube_lemma (hA t) hK hn hp
    obtain ⟨U', hU'o, hU'B, hU'f, hU'sub⟩ := ih v hv hKv
    refine ⟨Function.update U' t u, ?_, ?_, ?_, ?_⟩
    · intro s
      by_cases hs : s = t
      · subst hs
        simpa using hu
      · simpa [Function.update_of_ne hs] using hU'o s
    · intro s
      by_cases hs : s = t
      · subst hs
        simpa [Finset.mem_insert] using hAu
      · have hmem : (if s ∈ insert t I then A s else {x0 s}) =
            (if s ∈ I then A s else {x0 s}) := by
          simp [Finset.mem_insert, hs]
        rw [hmem, Function.update_of_ne hs]
        exact hU'B s
    · refine (hU'f.insert t).subset (fun s hs => ?_)
      by_cases hst : s = t
      · simp [hst]
      · right
        simp only [Set.mem_ofPred_eq, Function.update_of_ne hst] at hs
        exact hs
    · intro z hz
      have hz' : Function.update z t (x0 t) ∈ Set.pi univ U' := by
        refine Set.mem_univ_pi.2 (fun s => ?_)
        by_cases hs : s = t
        · subst hs
          have h0 := hU'B s
          simp only [ht, ite_false] at h0
          simp only [Function.update_self]
          exact h0 (mem_singleton _)
        · have hzs := Set.mem_univ_pi.1 hz s
          rw [Function.update_of_ne hs] at hzs
          simpa [Function.update_of_ne hs] using hzs
      have hzv : Function.update z t (x0 t) ∈ v := hU'sub hz'
      have hzt : z t ∈ u := by
        have := Set.mem_univ_pi.1 hz t
        simpa using this
      have hin := huv (show (z t, Function.update z t (x0 t)) ∈ u ×ˢ v from ⟨hzt, hzv⟩)
      simpa [Function.update_idem] using hin

/-- Engelking 3.2.10 (Wallace) without the Hausdorff clause: if `A s` is a quasi-compact subset of `X s`,
then every open set `W` of the product containing `∏ A s` contains a box `∏ U s` with `∏ A s ⊆ ∏ U s`,
where all but finitely many `U s` equal `X s`. -/
theorem wallace_quasiCompact {S : Type v} (X : S → Type u) [∀ s, TopologicalSpace (X s)]
    (A : ∀ s, Set (X s)) (hA : ∀ s, IsCompact (A s))
    (W : Set (∀ s, X s)) (hW : IsOpen W) (hAW : Set.pi univ A ⊆ W) :
    ∃ U : ∀ s, Set (X s), (∀ s, IsOpen (U s)) ∧ {s | U s ≠ univ}.Finite ∧
      Set.pi univ A ⊆ Set.pi univ U ∧ Set.pi univ U ⊆ W := by
  classical
  by_cases hne : ∀ s, (A s).Nonempty
  · choose x0 hx0 using hne
    -- Local boxes around the points of `∏ A`.
    have hloc : ∀ x : {x : ∀ s, X s // x ∈ Set.pi univ A}, ∃ (I : Finset S)
        (u : ∀ s, Set (X s)), (∀ s, s ∈ I → IsOpen (u s) ∧ x.1 s ∈ u s) ∧
          (I : Set S).pi u ⊆ W :=
      fun x => isOpen_pi_iff.1 hW x.1 (hAW x.2)
    choose I u hIu hIW using hloc
    have hopen : ∀ x, IsOpen ((I x : Set S).pi (u x)) := fun x =>
      isOpen_set_pi (I x).finite_toSet (fun s hs => (hIu x s (Finset.mem_coe.1 hs)).1)
    have hcov : Set.pi univ A ⊆ ⋃ x, (I x : Set S).pi (u x) := by
      intro y hy
      refine Set.mem_iUnion.2 ⟨⟨y, hy⟩, fun s hs => ?_⟩
      exact (hIu ⟨y, hy⟩ s (Finset.mem_coe.1 hs)).2
    obtain ⟨T, hT⟩ := (isCompact_univ_pi hA).elim_finite_subcover
      (fun x => (I x : Set S).pi (u x)) hopen hcov
    obtain ⟨J, hJ⟩ : ∃ J : Finset S, ∀ x ∈ T, ∀ s ∈ I x, s ∈ J :=
      ⟨T.biUnion (fun x => I x), fun x hx s hs => Finset.mem_biUnion.2 ⟨x, hx, hs⟩⟩
    set O : Set (∀ s, X s) := ⋃ x ∈ T, (I x : Set S).pi (u x) with hO_def
    have hOopen : IsOpen O := isOpen_iUnion fun x => isOpen_iUnion fun _ => hopen x
    have hOW : O ⊆ W := Set.iUnion₂_subset fun x _ => hIW x
    have hKO : Set.pi univ (fun s => if s ∈ J then A s else {x0 s}) ⊆ O := by
      intro y hy
      have hyA : y ∈ Set.pi univ A := by
        refine Set.mem_univ_pi.2 (fun s => ?_)
        have hys := Set.mem_univ_pi.1 hy s
        by_cases hs : s ∈ J
        · simp only [hs, ite_true] at hys
          exact hys
        · simp only [hs, ite_false, mem_singleton_iff] at hys
          rw [hys]
          exact hx0 s
      exact (hT hyA)
    obtain ⟨U, hUo, hUB, hUf, hUsub⟩ :=
      finite_box_inside_open A hA x0 J O hOopen hKO
    refine ⟨fun s => if s ∈ J then U s else univ, ?_, ?_, ?_, ?_⟩
    · intro s
      by_cases hs : s ∈ J
      · simp only [hs, ite_true]; exact hUo s
      · simp only [hs, ite_false]; exact isOpen_univ
    · refine hUf.subset (fun s hs => ?_)
      by_cases hsJ : s ∈ J
      · simpa [hsJ] using hs
      · simp [hsJ] at hs
    · intro x hx
      refine Set.mem_univ_pi.2 (fun s => ?_)
      have hxs := Set.mem_univ_pi.1 hx s
      by_cases hsJ : s ∈ J
      · have hB := hUB s
        simp only [hsJ, ite_true] at hB
        simp only [hsJ, ite_true]
        exact hB hxs
      · simp [hsJ]
    · intro y hy
      have hyV := Set.mem_univ_pi.1 hy
      have hy' : (fun s => if s ∈ J then y s else x0 s) ∈ Set.pi univ U := by
        refine Set.mem_univ_pi.2 (fun s => ?_)
        by_cases hsJ : s ∈ J
        · have := hyV s
          simp only [hsJ, ite_true] at this
          simp only [hsJ, ite_true]
          exact this
        · have hB := hUB s
          simp only [hsJ, ite_false, singleton_subset_iff] at hB
          simp only [hsJ, ite_false]
          exact hB
      have hyO := hUsub hy'
      obtain ⟨x, hxT, hyx⟩ := Set.mem_iUnion₂.1 hyO
      have hyx' : y ∈ (I x : Set S).pi (u x) := by
        intro s hs
        have hsJ : s ∈ J := hJ x hxT s (Finset.mem_coe.1 hs)
        have := hyx s hs
        simpa [hsJ] using this
      exact hOW (Set.mem_iUnion₂.2 ⟨x, hxT, hyx'⟩)
  · -- Some factor is empty, so `∏ A` is empty.
    obtain ⟨s0, hs0'⟩ : ∃ s, A s = ∅ := by
      by_contra hc
      exact hne (fun s => Set.nonempty_iff_ne_empty.2 (fun h => hc ⟨s, h⟩))
    refine ⟨fun r => (if r = s0 then (∅ : Set (X r)) else univ), ?_, ?_, ?_, ?_⟩
    · intro r
      by_cases hr : r = s0
      · simp [hr]
      · simp [hr]
    · refine (Set.finite_singleton s0).subset (fun r hr => ?_)
      by_contra h
      have h' : r ≠ s0 := fun e => h (by simp [e])
      exact hr (by simp [h'])
    · intro x hx
      have := Set.mem_univ_pi.1 hx s0
      rw [hs0'] at this
      exact absurd this (Set.notMem_empty _)
    · intro y hy
      have := Set.mem_univ_pi.1 hy s0
      simp at this

end Engelking
