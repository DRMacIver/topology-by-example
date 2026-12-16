/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MetricBridge

/-!
# Fréchet–Urysohn bouquets

When the labels are discrete, a point in the closure is already in the closure
on one copy. At a shared port, infinitely many copies prevent first countability.

This file was written by Codex (OpenAI's AI model) and extended by Gemini (Google's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample
namespace PortBouquet

variable {Y : Type} {P : Set Y} (B : Type*) (p : P)

private theorem sameCopy {b d : B} {x y : Y} (h : copy B p b x = copy B p d y)
    (hx : x ∉ P) : b = d ∧ x = y := by
  have he := congrArg (project B p) h
  simp only [project_copy] at he
  subst y
  simp only [copy, PortAdjunction.copy, hx, ↓reduceDIte, PortAdjunction.bulk.injEq, and_true] at h
  exact ⟨h,rfl⟩

variable [TopologicalSpace Y] [TopologicalSpace B] [DiscreteTopology B]

theorem frechet [Nonempty B] [FrechetUrysohnSpace Y] (hP : ∀ s ⊆ P, IsClosed s) :
    FrechetUrysohnSpace (Space B p) := by
  refine ⟨fun S x hx ↦ ?_⟩
  let T := ⋃ b, copy B p b '' closure (copy B p b ⁻¹' S)
  have hs : S ⊆ T := by
    intro w hw
    obtain ⟨b,y,rfl⟩ := exists_copy B p w
    exact mem_iUnion.mpr ⟨b,y,subset_closure hw,rfl⟩
  have hc : IsClosed T := by
    refine PortAdjunction.isClosed_iff.mpr ⟨isClosed_discrete _,fun b ↦ ?_⟩
    have e : copy B p b ⁻¹' T = closure (copy B p b ⁻¹' S) ∪ (P ∩ (copy B p b ⁻¹' T)) := by
      ext y
      constructor
      · intro hy
        by_cases hp : y ∈ P
        · exact .inr ⟨hp,hy⟩
        obtain ⟨d,z,hz,he⟩ := mem_iUnion.mp hy
        obtain ⟨rfl,rfl⟩ := sameCopy B p he.symm hp
        exact .inl hz
      · rintro (hy|⟨_,hy⟩)
        · exact mem_iUnion.mpr ⟨b,y,hy,rfl⟩
        · exact hy
    rw [e]
    exact isClosed_closure.union (hP _ inter_subset_left)
  obtain ⟨b,y,hy,rfl⟩ := mem_iUnion.mp (closure_minimal hs hc hx)
  obtain ⟨u,hu,ht⟩ := mem_closure_iff_seq_limit.mp hy
  exact ⟨copy B p b ∘ u,hu,(embedding B p b).continuous.continuousAt.tendsto.comp ht⟩

theorem notFirst [Infinite B] [T1Space Y] (q : Other p)
    (meet : ∀ V : Set Y, IsOpen V → q.point.val ∈ V → ∃ y ∈ V, y ∉ P) :
    ¬FirstCountableTopology (Space B p) := by
  intro h
  obtain ⟨V,hV⟩ := Filter.exists_antitone_basis (𝓝 (shared B p q))
  let d := Infinite.natEmbedding B
  have step (n : ℕ) : ∃ y ∈ copy B p (d n) ⁻¹' interior (V n), y ∉ P := by
    apply meet _ (isOpen_interior.preimage (embedding B p (d n)).continuous)
    rw [mem_preimage, copy_shared]
    exact mem_interior_iff_mem_nhds.mpr (hV.mem n)
  choose y hy hp using step
  let f (n : ℕ) := copy B p (d n) (y n)
  have hc : IsClosed (range f) := by
    refine PortAdjunction.isClosed_iff.mpr ⟨isClosed_discrete _,fun b ↦ ?_⟩
    apply Set.Subsingleton.isClosed
    rintro u ⟨i,hi⟩ v ⟨j,hj⟩
    obtain ⟨ei,rfl⟩ := sameCopy B p hi (hp i)
    obtain ⟨ej,rfl⟩ := sameCopy B p hj (hp j)
    rw [d.injective (ei.trans ej.symm)]
  have hn : shared B p q ∉ range f := by
    rintro ⟨n,he⟩
    rw [← copy_shared B p (d n) q] at he
    exact hp n ((injective_copy B p (d n) he).symm ▸ q.point.property)
  obtain ⟨n,hs⟩ := hV.mem_iff.mp (hc.isOpen_compl.mem_nhds hn)
  exact hs (interior_subset (hy n)) (mem_range_self n)

end PortBouquet

namespace FanDecoration

/-- The finite closed cover of the decorated model preserves the Fréchet–Urysohn property. -/
instance frechet {J : Type} {U : Ultrafilter J} {Y : Type} [TopologicalSpace Y]
    [FrechetUrysohnSpace Y] {F : LiphamBouquet.IndexedFrame U Y} (R : Row F) :
    FrechetUrysohnSpace (Space R) := by
  refine ⟨fun s x hx ↦ ?_⟩
  have hcov : s = (s ∩ range ApexWedge.left) ∪ (s ∩ range ApexWedge.right) := by
    ext z
    simp only [mem_union, mem_inter_iff]
    refine ⟨fun hz ↦ ?_, fun h ↦ h.elim And.left And.left⟩
    rcases (show z ∈ (range ApexWedge.left ∪ range ApexWedge.right : Set (Space R)) by
      rw [ApexWedge.cover]; trivial) with hl | hr
    · exact Or.inl ⟨hz, hl⟩
    · exact Or.inr ⟨hz, hr⟩
  rw [hcov, closure_union] at hx
  rcases hx with hl | hr
  · have hmem : x ∈ range ApexWedge.left :=
      (leftClosed R).isClosed_range.closure_subset_iff.mpr inter_subset_right hl
    obtain ⟨y, rfl⟩ := hmem
    have hy : y ∈ closure (ApexWedge.left ⁻¹' s) := by
      rw [(leftClosed R).isInducing.closure_eq_preimage_closure_image, mem_preimage,
        image_preimage_eq_inter_range]
      exact hl
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hy
    exact ⟨ApexWedge.left ∘ u, hu, (leftClosed R).continuous.tendsto y |>.comp ht⟩
  · have hmem : x ∈ range ApexWedge.right :=
      (rightClosed R).isClosed_range.closure_subset_iff.mpr inter_subset_right hr
    obtain ⟨z, rfl⟩ := hmem
    have hz : z ∈ closure (ApexWedge.right ⁻¹' s) := by
      rw [(rightClosed R).isInducing.closure_eq_preimage_closure_image, mem_preimage,
        image_preimage_eq_inter_range]
      exact hr
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hz
    exact ⟨ApexWedge.right ∘ u, hu, (rightClosed R).continuous.tendsto z |>.comp ht⟩

open Cardinal in
/-- Cardinality bound for the decorated model when the base model has size at most `κ`. -/
theorem size_le {J : Type} {U : Ultrafilter J} {Y : Type} [TopologicalSpace Y]
    {F : LiphamBouquet.IndexedFrame U Y} (R : Row F) {κ : Cardinal.{0}}
    (hY : #Y ≤ κ) (hc : 𝔠 ≤ κ) : #(Space R) ≤ κ := by
  have hs : Surjective (Sum.elim ApexWedge.left ApexWedge.right :
      Y ⊕ BiconnectedBridge.Z → Space R) := by
    intro x
    rcases (show x ∈ (range ApexWedge.left ∪ range ApexWedge.right : Set (Space R)) by
      rw [ApexWedge.cover]; trivial) with ⟨y, rfl⟩ | ⟨z, rfl⟩
    · exact ⟨.inl y, rfl⟩
    · exact ⟨.inr z, rfl⟩
  refine (mk_le_of_surjective hs).trans ?_
  have hz : #BiconnectedBridge.Z = 𝔠 :=
    (mk_congr KnasterKuratowski.paramsHomeomorph.symm.toEquiv).trans FanCardinality.punctured
  rw [mk_sum, lift_id, lift_id, hz]
  exact (add_le_add hY hc).trans_eq (add_eq_self (aleph0_le_continuum.trans hc))

end FanDecoration

namespace MetricBridge
open FanBridgeTree BiconnectedBridge FanTests PrunedFan LiphamBouquet PortBouquet

/-- The countably indexed metric bridge tree on the small cube. -/
abbrev Countable := Space ℕ

/-- The uniformly indexed metric bridge tree on the small cube. -/
abbrev Uniform := Space SequentialBridge.I

/-- Shared ports of the countably indexed metric bridge tree. -/
abbrev cFrame := ports (A := ℕ)

/-- Shared ports of the uniformly indexed metric bridge tree. -/
abbrev uFrame := ports (A := SequentialBridge.I)

/-- Marked row for decorating the countably indexed metric bridge tree. -/
abbrev cRow := row (A := ℕ)

/-- Marked row for decorating the uniformly indexed metric bridge tree. -/
abbrev uRow := row (A := SequentialBridge.I)

/-- Discrete-label bouquet over the countably indexed metric bridge tree. -/
abbrev CountablePlain (B : Type*) := Over cFrame B

/-- Discrete-label bouquet over the decorated countably indexed metric bridge tree. -/
abbrev CountableExtra (B : Type*) := Over (FanDecoration.frame cRow) B

/-- Discrete-label bouquet over the uniformly indexed metric bridge tree. -/
abbrev UniformPlain (B : Type*) := Over uFrame B

/-- Discrete-label bouquet over the decorated uniformly indexed metric bridge tree. -/
abbrev UniformExtra (B : Type*) := Over (FanDecoration.frame uRow) B

section General

variable {A : Type} [FanTests.System A] [Infinite A] [Scale A]

omit [Scale A] in
instance : ParacompactSpace (Space A) := paracompactSpace_of_pseudoMetrizableSpace

omit [Scale A] in
private theorem exists_other_port (F : IndexedFrame (system A) (Space A)) :
    Nonempty (Other (port F)) := by
  have hn : {i | i ≠ LiphamBouquet.index (system A)} ∈ system A :=
    Ultrafilter.compl_mem_iff_notMem.mpr (F.free _)
  obtain ⟨j, hj⟩ := (system A).nonempty_of_mem hn
  exact ⟨⟨⟨F.a j, mem_range_self j⟩, fun e ↦ hj (F.inj (congrArg Subtype.val e))⟩⟩

private theorem exists_other_decorated :
    Nonempty (Other (port (FanDecoration.frame (row (A := A))))) := by
  have hn : {i | i ≠ LiphamBouquet.index (system A)} ∈ system A :=
    Ultrafilter.compl_mem_iff_notMem.mpr ((FanDecoration.frame (row (A := A))).free _)
  obtain ⟨j, hj⟩ := (system A).nonempty_of_mem hn
  exact ⟨⟨⟨(FanDecoration.frame (row (A := A))).a j, mem_range_self j⟩,
    fun e ↦ hj ((FanDecoration.frame (row (A := A))).inj (congrArg Subtype.val e))⟩⟩

theorem not_sequentiallyDiscrete_model : ¬SequentiallyDiscreteSpace (Space A) := by
  intro h
  obtain ⟨u, hu, hinj⟩ : ∃ u : ℕ → Z, Tendsto u atTop (𝓝 q) ∧ ∀ n, u n ≠ q := by
    have hq : q ∈ closure ({q}ᶜ : Set Z) := by
      rw [mem_closure_iff]
      intro V hV hqV
      obtain ⟨z, hzV, hzq⟩ : ∃ z ∈ V, z ≠ q := by
        by_contra! hall
        have hc : IsClopen V :=
          ⟨Set.Subsingleton.isClosed (fun _ hx _ hy ↦ (hall _ hx).trans (hall _ hy).symm), hV⟩
        exact p_ne_q (hall p (KnasterKuratowski.mem_of_isClopen hc (a := q) (b := p) rfl hqV))
      exact ⟨z, hzV, hzq⟩
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hq
    exact ⟨u, ht, hu⟩
  let r := row (A := A)
  obtain ⟨n, hn⟩ :=
    (h.eventually_eq_of_tendsto _ _ ((r.cont.tendsto q).comp hu)).exists
  exact hinj n (r.inj hn)

variable (B : Type*) [TopologicalSpace B]

omit [Scale A] in
theorem plainFrechet [Nonempty B] [DiscreteTopology B] :
    FrechetUrysohnSpace (Over (ports (A := A)) B) :=
  PortBouquet.frechet B (port (ports (A := A))) (ports (A := A)).closed

theorem extraFrechet [Nonempty B] [DiscreteTopology B] :
    FrechetUrysohnSpace (Over (FanDecoration.frame (row (A := A))) B) :=
  PortBouquet.frechet B (port (FanDecoration.frame (row (A := A))))
    (FanDecoration.frame (row (A := A))).closed

theorem plainNotFirst [Infinite B] [DiscreteTopology B] :
    ¬FirstCountableTopology (Over (ports (A := A)) B) := by
  obtain ⟨q₀⟩ := exists_other_port (ports (A := A))
  apply PortBouquet.notFirst B (port (ports (A := A))) q₀
  intro V hV hq
  obtain ⟨y, hyV, _, hna⟩ := higher hV hq
  refine ⟨y, hyV, ?_⟩
  rintro ⟨i, hi⟩
  exact hna ⟨i, congrArg Subtype.val hi⟩

theorem extraNotFirst [Infinite B] [DiscreteTopology B] :
    ¬FirstCountableTopology (Over (FanDecoration.frame (row (A := A))) B) := by
  obtain ⟨q₀⟩ := exists_other_decorated (A := A)
  apply PortBouquet.notFirst B (port (FanDecoration.frame (row (A := A)))) q₀
  intro V hV hq
  obtain ⟨i, hi⟩ := q₀.point.property
  have hpre : (ports (A := A)).a i ∈ ApexWedge.left ⁻¹' V := by
    change ApexWedge.left ((ports (A := A)).a i) ∈ V
    have heq : ApexWedge.left ((ports (A := A)).a i) = q₀.point.val := hi
    rwa [heq]
  obtain ⟨y, hyV, _, hna⟩ := higher (hV.preimage ApexWedge.continuous_left) hpre
  refine ⟨ApexWedge.left y, hyV, ?_⟩
  rintro ⟨j, hj⟩
  exact hna ⟨j, congrArg Subtype.val (ApexWedge.left.inj hj)⟩

omit [Scale A] in
theorem plainNotLindelof [Nonempty B] :
    ¬LindelofSpace (Over (ports (A := A)) B) := by
  intro h
  exact notLindelof (LindelofSpace.of_continuous_surjective
    (continuous_project B (port (ports (A := A))))
    (fun y ↦ ⟨_, project_copy B (port (ports (A := A))) (Classical.arbitrary B) y⟩))

theorem extraNotLindelof [Nonempty B] :
    ¬LindelofSpace (Over (FanDecoration.frame (row (A := A))) B) := by
  intro h
  let p := port (FanDecoration.frame (row (A := A)))
  apply notLindelof (A := A)
  apply LindelofSpace.of_continuous_surjective
    ((FanDecoration.continuous_fold (row (A := A))).comp (continuous_project B p))
  intro y
  refine ⟨copy B p (Classical.arbitrary B) (ApexWedge.left y), ?_⟩
  rw [Function.comp_apply, project_copy]
  rfl

theorem plainNoPoint [Nonempty B] :
    ¬HasDispersionPoint (Over (ports (A := A)) B) :=
  noPoint (PortBouquet.embedding B (port (ports (A := A))) (Classical.arbitrary B))

theorem extraNoPoint [Nonempty B] :
    ¬HasDispersionPoint (Over (FanDecoration.frame (row (A := A))) B) :=
  noPoint ((PortBouquet.embedding B (port (FanDecoration.frame (row (A := A))))
    (Classical.arbitrary B)).comp (FanDecoration.leftClosed (row (A := A))).isEmbedding)

theorem plainNotSD [Nonempty B] :
    ¬SequentiallyDiscreteSpace (Over (ports (A := A)) B) :=
  PortBouquet.notSD B (port (ports (A := A))) not_sequentiallyDiscrete_model

theorem extraNotSD [Nonempty B] :
    ¬SequentiallyDiscreteSpace (Over (FanDecoration.frame (row (A := A))) B) := by
  intro h
  have he := (PortBouquet.embedding B (port (FanDecoration.frame (row (A := A))))
    (Classical.arbitrary B)).comp (FanDecoration.leftClosed (row (A := A))).isEmbedding
  apply not_sequentiallyDiscrete_model (A := A)
  refine ⟨fun u x hu ↦ ?_⟩
  exact (h.eventually_eq_of_tendsto _ _ ((he.continuous.tendsto x).comp hu)).mono
    fun _ e ↦ he.injective e

end General

theorem countableExtra_size : #(FanDecoration.Space cRow) = 𝔠 :=
  FanDecoration.size cRow size_nat

theorem uniformExtra_size_le : #(FanDecoration.Space uRow) ≤ 2 ^ 𝔠 :=
  FanDecoration.size_le uRow size_uniform (cantor _).le

theorem uniformPlainNoCountable (B : Type*) [TopologicalSpace B] [Nonempty B] :
    ¬HasCountableDispersionSet (UniformPlain B) :=
  PortBouquet.noCountable B (port uFrame) noCountable

theorem uniformExtraNoCountable (B : Type*) [TopologicalSpace B] [Nonempty B] :
    ¬HasCountableDispersionSet (UniformExtra B) := by
  intro hd
  obtain ⟨D, hc, ht⟩ := hd.exists_set
  let f : Uniform → UniformExtra B :=
    PortBouquet.copy B (port (FanDecoration.frame uRow)) (Classical.arbitrary B) ∘ ApexWedge.left
  have he : IsEmbedding f :=
    (PortBouquet.embedding B (port (FanDecoration.frame uRow))
      (Classical.arbitrary B)).comp (FanDecoration.leftClosed uRow).isEmbedding
  apply noCountable
  refine ⟨f ⁻¹' D, hc.preimage he.injective, ?_⟩
  intro C hs hC x hx y hy
  exact he.injective (ht _ (image_subset_iff.mpr hs) (hC.image _ he.continuous.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

theorem over_size_le_two_pow_c {Y : Type} [TopologicalSpace Y] (F : Frame Y)
    (hY : #Y ≤ 2 ^ 𝔠) (B : Type*) [Nonempty B] :
    (#B = 2 ^ 𝔠 → #(Over F B) = 2 ^ 𝔠) ∧
    (#B ≤ 2 ^ 𝔠 → #(Over F B) ≤ 2 ^ 𝔠) ∧
    (#(Over F B) ≤ 2 ^ 𝔠 → #B ≤ 2 ^ 𝔠) ∧
    (#(Over F B) ≤ 𝔠 → #B ≤ 𝔠) := by
  have hbase : #B ≤ #(Over F B) :=
    mk_le_of_injective (f := PortBouquet.base B (port F))
      fun _ _ e ↦ Sum.inl.inj (PortAdjunction.spine.inj e)
  have hle (hB : #B ≤ 2 ^ 𝔠) : #(Over F B) ≤ 2 ^ 𝔠 := by
    have hs : Surjective (fun a : B × Y ↦ copy B (port F) a.1 a.2) := by
      intro x
      obtain ⟨b, y, rfl⟩ := exists_copy B (port F) x
      exact ⟨(b, y), rfl⟩
    refine (mk_le_of_surjective hs).trans ?_
    simp only [mk_prod, lift_uzero]
    have hY' : lift #Y ≤ 2 ^ 𝔠 := by
      simpa only [lift_power, lift_ofNat, lift_continuum] using lift_le.mpr hY
    exact (mul_le_mul' hB hY').trans_eq
      (mul_eq_self (aleph0_le_continuum.trans (cantor _).le))
  exact ⟨fun hB ↦ le_antisymm (hle hB.le) (hB ▸ hbase), hle,
    fun h ↦ hbase.trans h, fun h ↦ hbase.trans h⟩

end MetricBridge

end TopologyByExample
