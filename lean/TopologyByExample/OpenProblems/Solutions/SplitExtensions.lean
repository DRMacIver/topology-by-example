/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import Mathlib.Order.Filter.Ultrafilter.Cardinality
import Mathlib.Topology.Separation.Connected
import TopologyByExample.Spaces.DoubleUltrafilter
import TopologyByExample.Spaces.RigidTreeAttachment
import TopologyByExample.Spaces.TwoLimitSequence
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.ExtensionDispersion
import TopologyByExample.Theorems.FixedPointProperty
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.RigidEnvelopeProperties
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.WeakConvergence

/-!
# Homogeneous and rigid extensions of a space with a doubled point

Use functions on X × ℕ taking each value in X countably infinitely often.
Permutations of the coordinates act transitively. Changing a single coordinate
embeds X, so the orbit retains obstructions to separation. The box topology
ensures that if convergent sequences in X are eventually constant, the same
holds in the orbit. Indeed in each coordinate one can exclude all the finitely
many values of the sequence different from that of the limit.

For the rigid examples use a tree attachment instead. We show that the
rigid envelope of the doubled ultrafilter space is totally disconnected.
Adding a single point whose only neighbourhood is the whole space produces
a rigid space with a dispersion point and a copy of βℕ. The two compact
sheets still have noncompact intersection. Applying the same one-point
operation to a rigid tree attachment to Cantor space gives examples of
cardinality continuum.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.SplitExtensions

open FrontierMined

noncomputable section

variable {X : Type}

private structure B (X : Type) where
  f : X × ℕ → X
  small : ∀ x, {i | f i = x}.Countable
  large : ∀ x, {i | f i = x}.Infinite

private theorem ext {p q : B X} (h : ∀ i, p.f i = q.f i) : p = q := by
  cases p
  cases q
  cases funext h
  rfl

private def initial (X : Type) : B X where
  f := Prod.fst
  small x := by
    refine Set.Countable.mono ?_ (countable_range fun n : ℕ ↦ (x, n))
    rintro ⟨y, n⟩ (rfl : y = x)
    exact ⟨n, rfl⟩
  large x := infinite_of_injective_forall_mem (f := fun n : ℕ ↦ (x, n))
    (fun _ _ e ↦ congrArg Prod.snd e) (fun _ ↦ rfl)

open Classical in
private def change (p : B X) (i : X × ℕ) (x : X) : B X where
  f j := if j = i then x else p.f j
  small y := ((p.small y).insert i).mono fun j hj ↦ by
    by_cases e : j = i
    · exact .inl e
    exact .inr (by simpa [e] using hj)
  large y := ((p.large y).sdiff (finite_singleton i)).mono fun j hj ↦ by
    simpa [show j ≠ i from hj.2] using hj.1

@[simp] private theorem at_change (p : B X) (i : X × ℕ) (x : X) :
    (change p i x).f i = x := by simp [change]

private def perm (e : Equiv.Perm (X × ℕ)) (p : B X) : B X where
  f i := p.f (e i)
  small x := (p.small x).preimage e.injective
  large x := (p.large x).preimage (fun _ _ ↦ e.surjective _)

variable [TopologicalSpace X]

private def box (U : X × ℕ → Set X) : Set (B X) := {p | ∀ i, p.f i ∈ U i}

private instance : TopologicalSpace (B X) where
  IsOpen S := ∀ p ∈ S, ∃ U, (∀ i, IsOpen (U i)) ∧ p ∈ box U ∧ box U ⊆ S
  isOpen_univ p _ := ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, fun _ ↦ trivial, subset_univ _⟩
  isOpen_inter _ _ h k p hp := by
    obtain ⟨U, hu, hpu, hU⟩ := h p hp.1
    obtain ⟨V, hv, hpv, hV⟩ := k p hp.2
    exact ⟨fun i ↦ U i ∩ V i, fun i ↦ (hu i).inter (hv i), fun i ↦ ⟨hpu i, hpv i⟩,
      fun _ hx ↦ ⟨hU fun i ↦ (hx i).1, hV fun i ↦ (hx i).2⟩⟩
  isOpen_sUnion _ h p hp := by
    obtain ⟨S, hs, hp⟩ := hp
    obtain ⟨U, hu, hpu, hU⟩ := h S hs p hp
    exact ⟨U, hu, hpu, hU.trans (subset_sUnion_of_mem hs)⟩

private theorem open_box {U : X × ℕ → Set X} (h : ∀ i, IsOpen (U i)) : IsOpen (box U) :=
  fun _ hp ↦ ⟨U, h, hp, Subset.rfl⟩

private theorem perm_cont (e : Equiv.Perm (X × ℕ)) : Continuous (perm e) := by
  apply continuous_def.mpr
  intro S h p hp
  obtain ⟨U, hu, hpu, hU⟩ := h _ hp
  refine ⟨U ∘ e.symm, fun i ↦ hu _, fun i ↦ ?_, fun q hq ↦ hU fun i ↦ ?_⟩
  · simpa [perm] using hpu (e.symm i)
  · simpa [perm] using hq (e i)

private instance : HomogeneousSpace (B X) where
  out p q := by
    have h (x : X) : Nonempty ({i // q.f i = x} ≃ {i // p.f i = x}) := by
      have := (p.small x).to_subtype
      have := (q.small x).to_subtype
      have := (p.large x).to_subtype
      have := (q.large x).to_subtype
      exact nonempty_equiv_of_countable
    let e := Equiv.ofFiberEquiv fun x ↦ (h x).some
    exact ⟨⟨⟨perm e, perm e.symm, fun a ↦ ext fun i ↦ by simp [perm],
      fun a ↦ ext fun i ↦ by simp [perm]⟩, perm_cont e, perm_cont e.symm⟩,
      ext (Equiv.ofFiberEquiv_map _ )⟩

private theorem ev (i : X × ℕ) : Continuous (fun p : B X ↦ p.f i) := by
  classical
  apply continuous_def.mpr
  intro U hu p hp
  refine ⟨fun j ↦ if j = i then U else univ, fun j ↦ ?_, fun j ↦ ?_, fun q hq ↦ ?_⟩
  · dsimp only
    split
    · exact hu
    exact isOpen_univ
  · dsimp only
    split
    · subst j; exact hp
    trivial
  simpa using hq i

private theorem axis (p : B X) (i : X × ℕ) : IsEmbedding (change p i) := by
  classical
  have hc : Continuous (change p i) := by
    apply continuous_def.mpr
    intro U hu
    apply isOpen_iff_forall_mem_open.mpr
    intro x hx
    obtain ⟨V, hv, hxv, hs⟩ := hu _ hx
    refine ⟨V i, fun y hy ↦ hs fun j ↦ ?_, hv i, by simpa using hxv i⟩
    by_cases e : j = i
    · simpa [e] using hy
    simpa [change, e] using hxv j
  exact .of_comp hc (ev i) (by simp only [Function.comp_def, at_change]; exact .id)

private instance [T1Space X] : T1Space (B X) where
  t1 p := by
    have he : {p} = ⋂ i, {q : B X | q.f i = p.f i} := by
      ext q
      exact ⟨fun h ↦ mem_iInter.mpr fun i ↦ congrArg (fun r : B X ↦ r.f i) h,
        fun h ↦ ext (mem_iInter.mp h)⟩
    rw [he]
    exact isClosed_iInter fun i ↦ (isClosed_singleton (x := p.f i)).preimage (ev i)

private instance [TotallyDisconnectedSpace X] : TotallyDisconnectedSpace (B X) where
  isTotallyDisconnected_univ _ _ hs _ hp _ hq := ext fun i ↦
    (hs.image _ (ev i).continuousOn).subsingleton (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)

private instance [T1Space X] [SequentiallyDiscreteSpace X] :
    SequentiallyDiscreteSpace (B X) where
  eventually_eq_of_tendsto u p h := by
    let A (i : X × ℕ) := (range fun n ↦ (u n).f i) \ {p.f i}
    have hf (i) : (A i).Finite := by
      obtain ⟨N, hN⟩ := eventually_atTop.1
        (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ (((ev i).tendsto p).comp h))
      apply ((finite_lt_nat N).image fun n ↦ (u n).f i).subset
      rintro _ ⟨⟨k, rfl⟩, hk⟩
      exact ⟨k, lt_of_not_ge fun e ↦ hk (hN k e), rfl⟩
    have ho := open_box (fun i ↦ (hf i).isClosed.isOpen_compl)
    filter_upwards [h.eventually (ho.mem_nhds (show p ∈ _ from fun i hi ↦ hi.2 rfl))]
      with n hn
    exact ext fun i ↦ by_contra fun e ↦ hn i ⟨mem_range_self n, e⟩

private abbrev D := DoubleUltrafilter.Space
private abbrev T := TwoLimitSequence

private instance : TotallyDisconnectedSpace D where
  isTotallyDisconnected_univ := by
    intro s _ hs
    have hp := (hs.image WithOrigins.proj WithOrigins.continuous_proj.continuousOn).subsingleton
    intro a ha b hb
    have hfin : s.Finite := by
      refine (finite_range (fun i : Bool ↦ WithOrigins.mk (p := DoubleUltrafilter.point)
        (WithOrigins.proj a) i)).subset ?_
      intro z hz
      obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk z
      have he := hp (mem_image_of_mem _ ha) (mem_image_of_mem _ hz)
      exact ⟨i, by rw [he, WithOrigins.proj_mk]⟩
    exact (hs.isDiscrete_iff_subsingleton.mp hfin.isDiscrete) ha hb

private instance : SequentiallyDiscreteSpace D := DoubleUltrafilter.sequentiallyDiscreteSpace

private instance : UniqueSequentialLimitsSpace (B D) :=
  uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

private theorem saturated (S : Set (B D)) : IsSaturated S := by
  refine Subset.antisymm ?_ (subset_saturation S)
  intro x hx
  by_contra hn
  exact (hx {x}ᶜ ⟨isOpen_compl_singleton, fun y hy he ↦ hn ((mem_singleton_iff.mp he) ▸ hy)⟩)
    (mem_singleton _)

private theorem incoherent : ¬CoherentSpace (B D) := by
  intro h
  apply DoubleUltrafilter.not_coherentSpace
  refine ⟨fun K L hk _ hl _ ↦ ?_⟩
  have he := axis (initial D) (WithOrigins.chart false DoubleUltrafilter.point, 0)
  rw [he.isCompact_iff, Set.image_inter he.injective]
  exact h.isCompact_inter _ _ (hk.image he.continuous) (saturated _)
    (hl.image he.continuous) (saturated _)

private theorem not_kc : ¬KCSpace (B D) := fun _ ↦ incoherent coherentSpace_of_kcSpace

private theorem not_hausdorff : ¬T2Space (B D) := fun _ ↦ not_kc kcSpace_of_t2Space

private theorem not_unique : ¬UniqueSequentialLimitsSpace (B T) := by
  intro h
  let i : T × ℕ := (TwoLimitSequence.lim false, 0)
  have he := axis (initial T) i
  have ht (b) := (he.continuous.tendsto _).comp (TwoLimitSequence.tendsto_nat b)
  have e := he.injective (h.eq_of_tendsto (ht false) (ht true))
  cases e

private instance : ContainsBetaNat (B D) := by
  obtain ⟨f, hf⟩ := DoubleUltrafilter.containsBetaNat
  exact ⟨_, (axis (initial D) (WithOrigins.chart false DoubleUltrafilter.point, 0)).comp hf⟩

open TwoLimitSequence in
private theorem not_semi : ¬SemiregularSpace (B T) := by
  classical
  intro h
  let i : T × ℕ := (lim false, 0)
  let p := initial T
  let q := change p i (lim true)
  have hp : p.f i = lim false := rfl
  have hq : q.f i = lim true := at_change _ _ _
  have hn : p ≠ q := fun e ↦ by
    have := hp.symm.trans ((congrArg (fun z : B T ↦ z.f i) e).trans hq)
    cases this
  obtain ⟨S, hs, hps, hS⟩ := h.isTopologicalBasis.mem_nhds_iff.mp
    (isOpen_compl_singleton.mem_nhds (show p ∈ {q}ᶜ from hn))
  obtain ⟨U, hu, hpu, hU⟩ := h.isTopologicalBasis.isOpen hs p hps
  let V (j : T × ℕ) := if j = i then insert (lim true) (U i) else U j
  have hv (j) : IsOpen (V j) := by
    unfold V
    split
    · apply isOpen_iff.mpr
      intro b hb
      rcases hb with he | he
      · exact ((isOpen_iff.mp (hu i)) false (hp ▸ hpu i)).mono fun _ hn ↦ .inr hn
      exact ((isOpen_iff.mp (hu i)) b he).mono fun _ hn ↦ .inr hn
    exact hu j
  have hqv : q ∈ box V := by
    intro j
    by_cases e : j = i
    · simp [e, V, hq]
    simpa [q, change, V, e] using hpu j
  suffices hqs : q ∈ S from hS hqs rfl
  rw [← show interior (closure S) = S from hs]
  apply mem_interior_iff_mem_nhds.mpr
  apply mem_of_superset ((open_box hv).mem_nhds hqv)
  intro z hz
  apply mem_closure_iff.mpr
  intro W hw hzw
  obtain ⟨R, hr, hzr, hR⟩ := hw z hzw
  have hvz : z.f i ∈ insert (lim true) (U i) := by simpa [V] using hz i
  by_cases hz' : z.f i = lim true
  · obtain ⟨x, hx, hy⟩ := nonempty_inter
      ((hu i).mem_nhds (hp ▸ hpu i)) ((hr i).mem_nhds (hz' ▸ hzr i))
    refine ⟨change z i x, hR fun j ↦ ?_, hU fun j ↦ ?_⟩
    · by_cases e : j = i
      · simpa [e] using hy
      simpa [change, e] using hzr j
    by_cases e : j = i
    · simpa [e] using hx
    simpa [change, V, e] using hz j
  exact ⟨z, hzw, hU fun j ↦ by
    by_cases e : j = i
    · subst j
      exact hvz.resolve_left hz'
    simpa [V, e] using hz j⟩

end

public section

/-- TBE-OP-8751. Homogeneous, sequentially discrete, not anticompact. -/
theorem op8751 : Curated100Frontier8751 :=
  ⟨B D, inferInstance, inferInstance, inferInstance,
    fun _ ↦ not_kc kcSpace_of_anticompactSpace_of_t1Space⟩

/-- TBE-OP-8774. Homogeneous, sequentially discrete, not coherent. -/
theorem op8774 : Curated100Frontier8774 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-8777. Homogeneous, totally disconnected, not completely regular. -/
theorem op8777 : Curated100Frontier8777 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, fun _ ↦ not_hausdorff inferInstance⟩

/-- TBE-OP-8880. Homogeneous, totally disconnected, not KC. -/
theorem op8880 : Curated100Frontier8880 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, not_kc⟩

/-- TBE-OP-8917. Homogeneous, sequentially discrete, not KC. -/
theorem op8917 : Curated100Frontier8917 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, not_kc⟩

/-- TBE-OP-9036. Homogeneous, unique sequential limits, not KC. -/
theorem op9036 : Curated100Frontier9036 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, not_kc⟩

/-- TBE-OP-9067. Homogeneous, totally disconnected, not regular. -/
theorem op9067 : Curated100Frontier9067 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, fun _ ↦ not_hausdorff inferInstance⟩

/-- TBE-OP-9155. Homogeneous, totally disconnected, not Hausdorff. -/
theorem op9155 : Curated100Frontier9155 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, not_hausdorff⟩

/-- TBE-OP-9354. Homogeneous, totally disconnected, not functionally Hausdorff. -/
theorem op9354 : Curated100Frontier9354 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, fun _ ↦ not_hausdorff inferInstance⟩

/-- TBE-OP-9416. Homogeneous, totally disconnected, not Urysohn. -/
theorem op9416 : Curated100Frontier9416 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, fun _ ↦ not_hausdorff inferInstance⟩

/-- TBE-OP-9417. Homogeneous, sequentially discrete, not KC square. -/
theorem op9417 : Curated100Frontier9417 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, fun _ ↦ not_kc kcSpace_of_kcSquare⟩

/-- TBE-OP-9528. Homogeneous, totally disconnected, with a sequence having two limits. -/
theorem op9528 : Curated100Frontier9528 :=
  ⟨B T, inferInstance, inferInstance, inferInstance, not_unique⟩

/-- TBE-OP-9535. Homogeneous, totally disconnected, not coherent. -/
theorem op9535 : Curated100Frontier9535 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9753. Homogeneous, totally disconnected, not totally separated. -/
theorem op9753 : Curated100Frontier9753 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, fun _ ↦ not_hausdorff inferInstance⟩

/-- TBE-OP-10303. A homogeneous sequentially discrete space containing βℕ. -/
theorem op10303 : Curated100Frontier10303 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10336. Homogeneous, totally disconnected, not semiregular. -/
theorem op10336 : Curated100Frontier10336 :=
  ⟨B T, inferInstance, inferInstance, inferInstance, not_semi⟩

/-- TBE-OP-10497. Homogeneous, unique sequential limits, not coherent. -/
theorem op10497 : Curated100Frontier10497 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, incoherent⟩

end

/-! ## Rigid extensions -/

namespace Rigid

open Cardinal hiding univ
open Spaces Spaces.RigidEnvelope Spaces.RigidEnvelope.Space

private instance : Fact (#D ≤ 2 ^ 𝔠) := by
  let g : Ultrafilter ℕ × Bool → D := fun x ↦ WithOrigins.mk x.1 x.2
  have hg : Function.Surjective g := by
    intro x
    obtain ⟨p, b, hp⟩ := WithOrigins.exists_mk x
    exact ⟨(p, b), hp⟩
  constructor
  refine (mk_le_of_surjective hg).trans ?_
  rw [mk_prod, lift_id, lift_id, mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0, mk_bool]
  have h := aleph0_le_continuum.trans (cantor 𝔠).le
  exact (Cardinal.mul_eq_left h ((by simp : (2 : Cardinal) ≤ ℵ₀).trans h) (by simp)).le

private abbrev E := Space D

private theorem clopen (x : Tree) (hx : 0 < (Branch.val k x).length) :
    IsClopen ((node : Tree → E) '' Branch.basic k x ∅) := by
  have hc := Branch.basic_clopen k x ∅ (Branch.empty_lt k x)
  refine ⟨isOpen_compl_iff.mp ?_, treeEmbedding.isOpenMap _ hc.isOpen⟩
  constructor
  · have he : (base : D → E) ⁻¹' (node '' Branch.basic k x ∅)ᶜ = univ := by
      ext
      simp
    rw [he]
    exact isOpen_univ
  refine ⟨?_, fun z _ ↦ ?_⟩
  · rw [preimage_compl, preimage_image_eq _ treeEmbedding.injective]
    exact hc.isClosed.isOpen_compl
  · have he (r : ℝ) (hr : node (mark z r) ∉ ((node : Tree → E) '' Branch.basic k x ∅)ᶜ) :
        x = mark z r := by
      have hs := Branch.basic_suffix k (treeEmbedding.injective.mem_set_image.mp (not_not.mp hr))
      have hl : (Branch.val k x).length ≤ 1 := hs.length_le
      exact hs.eq_of_length (show (Branch.val k x).length = 1 from by omega)
    apply Set.Subsingleton.countable
    intro r hr s hs
    exact (mark_inj ((he r hr).symm.trans (he s hs))).2

private instance : TotallyDisconnectedSpace E where
  isTotallyDisconnected_univ S _ hs := by
    by_cases h : ∃ x : Tree, node x ∈ S ∧ 0 < (Branch.val k x).length
    · obtain ⟨x, hx, hpos⟩ := h
      have hi := hs.subset_isClopen (clopen x hpos)
        ⟨_, hx, mem_image_of_mem node (Branch.mem_basic k x ∅)⟩
      exact (treeEmbedding.isEmbedding.isTotallyDisconnected_range.mpr inferInstance) _
        (hi.trans (image_subset_range _ _)) hs
    let root : E := node (Branch.pt k [])
    have he (x : Tree) (hx : node x ∈ S) : node x = root := by
      have hn : (Branch.val k x).length = 0 :=
        Nat.eq_zero_of_not_pos fun hpos ↦ h ⟨x, hx, hpos⟩
      exact congrArg node (List.length_eq_zero_iff.mp hn)
    by_cases hr : root ∈ S
    · have ho := (treeEmbedding (Z := D)).isOpen_range
      have ht : S ⊆ range node ∪ {root}ᶜ := by
        intro y _
        by_cases hy : y = root
        · exact .inl (hy.symm ▸ mem_range_self _)
        exact .inr hy
      intro x hx y hy
      have hh (z : E) (hz : z ∈ S) : z = root := by
        by_contra hz'
        obtain ⟨w, hw, ⟨t, rfl⟩, hw'⟩ := hs _ _ ho isClosed_singleton.isOpen_compl ht
          ⟨root, hr, mem_range_self _⟩ ⟨z, hz, hz'⟩
        exact hw' (he t hw)
      exact (hh x hx).trans (hh y hy).symm
    refine (baseEmbedding.isEmbedding.isTotallyDisconnected_range.mpr inferInstance) _ ?_ hs
    rintro (z | x) hx
    · exact mem_range_self _
    exact (hr (he x hx ▸ hx)).elim

private abbrev Y := OpenExtension E

private instance : RigidSpace Y := HomeoGroups.openExtension_rigid_iff.mpr inferInstance

private instance : HasDispersionPoint Y := OpenExtension.hasDispersionPoint_iff.mpr inferInstance

private instance : ContainsBetaNat Y := by
  obtain ⟨g, hg⟩ := DoubleUltrafilter.containsBetaNat.out
  exact ⟨OpenExtension.some ∘ base ∘ g,
    OpenExtension.isEmbedding_some.comp (baseEmbedding.isEmbedding.comp hg)⟩

private theorem incoherent : ¬CoherentSpace Y :=
  fun h ↦ notCoherent DoubleUltrafilter.not_coherentSpace (OpenExtension.coherentSpace_iff.mp h)

private abbrev Cantor := ℕ → Bool
private abbrev W := RigidTreeAttachment.Space Cantor
private abbrev Z := OpenExtension W

private instance : RigidSpace Z := HomeoGroups.openExtension_rigid_iff.mpr inferInstance

private instance : HasDispersionPoint Z := OpenExtension.hasDispersionPoint_iff.mpr inferInstance

private theorem size : #Z = 𝔠 := by
  have h : #Cantor = 𝔠 := by simp [Cantor, two_power_aleph0]
  let g := Sum.elim (RigidTreeAttachment.Space.base : Cantor → W) RigidTreeAttachment.Space.tree
  have hg : Function.Surjective g := by
    rintro (c | t)
    · exact ⟨.inl c, rfl⟩
    · exact ⟨.inr t, rfl⟩
  have hk : #W = 𝔠 := by
    refine le_antisymm ((mk_le_of_surjective hg).trans ?_)
      (h.ge.trans (mk_le_of_injective RigidTreeAttachment.base_closedEmbedding.injective))
    rw [mk_sum, lift_id, lift_id, h]
    exact (add_le_add le_rfl mk_le_aleph0).trans_eq continuum_add_aleph0
  change #(Option W) = _
  rw [mk_option, hk, add_one_eq aleph0_le_continuum]

public section

/-- TBE-OP-7126. A rigid space containing βℕ and having a dispersion point. -/
theorem op7126 : Curated100Frontier7126 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-7828. A rigid biconnected space containing βℕ. -/
theorem op7828 : Curated100Frontier7828 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-7952. A rigid space containing βℕ and having the fixed-point property. -/
theorem op7952 : Curated100Frontier7952 :=
  ⟨Y, inferInstance, inferInstance, OpenExtension.fixedPointProperty, inferInstance⟩

/-- TBE-OP-8129. A rigid space with a dispersion point failing coherence. -/
theorem op8129 : Curated100Frontier8129 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-8173. A rigid biconnected space failing coherence. -/
theorem op8173 : Curated100Frontier8173 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9117. A rigid space of cardinality continuum with a dispersion point. -/
theorem op9117 : Curated100Frontier9117 :=
  ⟨Z, inferInstance, size, inferInstance, inferInstance⟩

/-- TBE-OP-9676. A rigid biconnected space of cardinality continuum. -/
theorem op9676 : Curated100Frontier9676 :=
  ⟨Z, inferInstance, inferInstance, size, inferInstance⟩

end

end Rigid

end TopologyByExample.OpenProblems.Solutions.SplitExtensions
