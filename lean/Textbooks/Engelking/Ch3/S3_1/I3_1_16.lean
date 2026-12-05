import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_15
open Set Topology
namespace Engelking

universe u

/-- A topology on `Option X` (the space `X` together with one extra point `none`): every set not
containing `none` is open, and a set `U` containing `none` is open when its trace on `X` belongs to
the filter `F`. -/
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

/-- The test space is `T₁` as soon as each point of `X` is separated from the others by a set of `F`. -/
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

/-- The test space is normal. -/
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

/-- Engelking 3.1.16, implication (i) ⇒ (ii). If a Hausdorff space `X` is compact, then the
projection `X × Y → Y` is a closed mapping for every topological space `Y` in the same universe.
Closed mappings include continuity, as in the glossary (§1.4). -/
theorem projection_isClosedMapping_of_isCompactSpace {X : Type u} [TopologicalSpace X] [T2Space X]
    (hX : IsCompactSpace X) :
    ∀ (Y : Type u) [TopologicalSpace Y], IsClosedMapping (Prod.snd : X × Y → Y) := by
  intro Y _
  have : CompactSpace X := ((Engelking.isCompactSpace_iff).1 hX).2
  unfold IsClosedMapping
  exact ⟨continuous_snd, fun A hA => isClosedMap_snd_of_compactSpace A hA⟩

/-- Engelking 3.1.16, implication (ii) ⇒ (iii). If the projection `X × Y → Y` is a closed mapping for
every topological space `Y`, then it is one for every normal space `Y`. This is immediate from the
hypothesis, since the normal spaces form a subclass of the spaces. -/
theorem projection_isClosedMapping_of_normal {X : Type u} [TopologicalSpace X] [T2Space X]
    (h : ∀ (Y : Type u) [TopologicalSpace Y], IsClosedMapping (Prod.snd : X × Y → Y)) :
    ∀ (Y : Type u) [TopologicalSpace Y], IsNormalSpace Y →
      IsClosedMapping (Prod.snd : X × Y → Y) := by
  intro Y _ _
  exact h Y

/-- Engelking 3.1.16, implication (iii) ⇒ (i). If a Hausdorff space `X` has the property that the
projection `X × Y → Y` is closed for every normal space `Y` (in the same universe), then `X` is
compact. The proof uses a normal test space built from `X` together with an extra point, and
a family of closed sets with the finite intersection property. -/
theorem isCompactSpace_of_projection_isClosedMapping_normal {X : Type u} [TopologicalSpace X]
    [T2Space X]
    (h : ∀ (Y : Type u) [TopologicalSpace Y], IsNormalSpace Y →
      IsClosedMapping (Prod.snd : X × Y → Y)) :
    IsCompactSpace X := by
  rw [Engelking.isCompactSpace_iff]
  refine ⟨inferInstance, ?_⟩
  rw [← isCompact_univ_iff, isCompact_iff_ultrafilter_le_nhds]
  intro f _
  by_contra hcon
  have hnc : ∀ x : X, ¬ (f : Filter X) ≤ 𝓝 x := fun x hx => hcon ⟨x, Set.mem_univ x, hx⟩
  -- Every point has a neighbourhood whose complement lies in the ultrafilter.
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
  have hN : IsNormalSpace (Option X) := testSpace_normal (f : Filter X) hT1
  have hclosed := (h (Option X) hN).2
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

end Engelking
