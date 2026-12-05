import Engelking.Glossary.Ch6
import Engelking.Ch2.S2_2.I2_2_1
import Engelking.Ch6.S6_2.I6_2_11
import Engelking.Ch6.S6_2.I6_2_4
open Set Topology
namespace Engelking

universe u

-- Injectivity of the canonical inclusion of a summand into the sum.
private lemma sigmaMk_injective_aux {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)] (s : S) :
    Function.Injective (Sigma.mk s : X s → Σ t, X t) :=
  (Topology.IsEmbedding.sigmaMk (i := s)).injective

-- A function on the sum that is `F` on the summand `s` and constant `c` on the other summands.
open scoped Classical in
private noncomputable def sigmaGlue {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (s : S) (F : X s → unitInterval) (c : unitInterval) : (Σ t, X t) → unitInterval :=
  fun p => if h : p.1 = s then F (cast (congrArg X h) p.2) else c

private lemma sigmaGlue_continuous {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (s : S) {F : X s → unitInterval} (hF : Continuous F) (c : unitInterval) :
    Continuous (sigmaGlue s F c) := by
  refine continuous_sigma fun t => ?_
  by_cases h : t = s
  · subst h
    convert hF using 1
    funext y
    simp [sigmaGlue]
  · have hfun : (fun y : X t => sigmaGlue s F c ⟨t, y⟩) = fun _ => c := by
      funext y
      simp [sigmaGlue, h]
    rw [hfun]
    exact continuous_const

private lemma sigmaGlue_mk {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (s : S) (F : X s → unitInterval) (c : unitInterval) (y : X s) :
    sigmaGlue s F c ⟨s, y⟩ = F y := by
  simp [sigmaGlue]

private lemma sigmaGlue_ne {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {s t : S} (h : t ≠ s) (F : X s → unitInterval) (c : unitInterval) (y : X t) :
    sigmaGlue s F c ⟨t, y⟩ = c := by
  simp [sigmaGlue, h]

-- The image of a clopen subset of a summand is clopen in the sum.
private lemma isClopen_sigmaMk_image {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {s : S} {V : Set (X s)} (hV : IsClopen V) : IsClopen (Sigma.mk s '' V : Set (Σ t, X t)) := by
  refine ⟨?_, ?_⟩
  · rw [isClosed_sigma_iff]
    intro t
    by_cases h : t = s
    · subst h
      rw [(sigmaMk_injective_aux _).preimage_image]
      exact hV.isClosed
    · have hempty : Sigma.mk t ⁻¹' (Sigma.mk s '' V : Set (Σ t, X t)) = ∅ := by
        ext y
        simp [Ne.symm h]
      rw [hempty]
      exact isClosed_empty
  · exact (Topology.IsOpenEmbedding.sigmaMk (i := s)).isOpenMap V hV.isOpen

-- A set in the sum that meets each summand in a clopen set is clopen.
private lemma isClopen_sigma_of {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {U : ∀ s, Set (X s)} (hU : ∀ s, IsClopen (U s)) :
    IsClopen {p : Σ s, X s | p.2 ∈ U p.1} := by
  refine ⟨?_, ?_⟩
  · exact isClosed_sigma_iff.2 fun t => (hU t).isClosed
  · exact isOpen_sigma_iff.2 fun t => (hU t).isOpen

/-- Engelking 6.2.13. For a non-empty index set and non-empty summands, the sum of the family is hereditarily
disconnected if and only if every summand is hereditarily disconnected. -/
theorem totallyDisconnectedSpace_sigma_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hS : Nonempty S) (hX : ∀ s, Nonempty (X s)) :
    TotallyDisconnectedSpace (Σ s, X s) ↔ ∀ s, TotallyDisconnectedSpace (X s) := by
  have _ := hS
  have _ := hX
  constructor
  · intro h s
    rw [hereditarilyDisconnected_iff]
    have hsum := hereditarilyDisconnected_iff.1 h
    intro A hA x hx y hy
    have himg : IsPreconnected (Sigma.mk s '' A : Set (Σ t, X t)) :=
      hA.image _ (continuous_sigmaMk (i := s)).continuousOn
    exact sigmaMk_injective_aux s
      (hsum _ himg (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
  · intro h
    have : ∀ s, TotallyDisconnectedSpace (X s) := h
    infer_instance

/-- Engelking 6.2.13. For a non-empty index set and non-empty summands, the sum of the family is zero-dimensional
if and only if every summand is zero-dimensional. -/
theorem isZeroDimensional_sigma_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hS : Nonempty S) (hX : ∀ s, Nonempty (X s)) :
    IsZeroDimensional (Σ s, X s) ↔ ∀ s, IsZeroDimensional (X s) := by
  constructor
  · intro h s
    obtain ⟨_, hT1, hZ⟩ := isZeroDimensional_iff.1 h
    rw [isZeroDimensional_iff]
    refine ⟨hX s, (Topology.IsEmbedding.sigmaMk (i := s)).t1Space, ?_⟩
    refine ZeroDimensionalSpace.of_isTopologicalBasis
      (u := (fun C : Set (Σ t, X t) => Sigma.mk s ⁻¹' C) '' {C : Set (Σ t, X t) | IsClopen C}) ?_ ?_
    · rintro _ ⟨C, hC, rfl⟩
      exact hC.preimage continuous_sigmaMk
    · apply TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
      · rintro _ ⟨C, hC, rfl⟩
        exact hC.isOpen.preimage continuous_sigmaMk
      · intro a U haU hUo
        have hopen : IsOpen (Sigma.mk s '' U : Set (Σ t, X t)) :=
          (Topology.IsOpenEmbedding.sigmaMk (i := s)).isOpenMap U hUo
        obtain ⟨C, hC, haC, hCU⟩ := exists_isClopen_mem_of_isOpen hopen ⟨a, haU, rfl⟩
        refine ⟨Sigma.mk s ⁻¹' C, ⟨C, hC, rfl⟩, haC, ?_⟩
        intro y hy
        obtain ⟨z, hz, hzy⟩ := hCU hy
        obtain rfl := sigmaMk_injective_aux s hzy
        exact hz
  · intro h
    have hZ : ∀ s, ZeroDimensionalSpace (X s) := fun s => (isZeroDimensional_iff.1 (h s)).2.2
    have hT1 : ∀ s, T1Space (X s) := fun s => (isZeroDimensional_iff.1 (h s)).2.1
    obtain ⟨s0⟩ := hS
    rw [isZeroDimensional_iff]
    refine ⟨?_, ?_, ?_⟩
    · obtain ⟨x0⟩ := hX s0
      exact ⟨⟨s0, x0⟩⟩
    · have : ∀ s, T1Space (X s) := hT1
      infer_instance
    · have hZ' : ∀ s, ZeroDimensionalSpace (X s) := hZ
      refine ZeroDimensionalSpace.of_isTopologicalBasis
        (u := {C : Set (Σ t, X t) | ∃ (s : S) (V : Set (X s)), IsClopen V ∧ C = Sigma.mk s '' V}) ?_ ?_
      · rintro C ⟨s, V, hV, rfl⟩
        exact isClopen_sigmaMk_image hV
      · apply TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
        · rintro C ⟨s, V, hV, rfl⟩
          exact (isClopen_sigmaMk_image hV).isOpen
        · rintro ⟨s, a⟩ U haU hUo
          have := hZ' s
          have hpre : IsOpen (Sigma.mk s ⁻¹' U : Set (X s)) := hUo.preimage continuous_sigmaMk
          obtain ⟨V, hV, haV, hVU⟩ := exists_isClopen_mem_of_isOpen hpre haU
          refine ⟨Sigma.mk s '' V, ⟨s, V, hV, rfl⟩, ⟨a, haV, rfl⟩, ?_⟩
          rintro _ ⟨y, hy, rfl⟩
          exact hVU hy

/-- Engelking 6.2.13. For a non-empty index set and non-empty summands, the sum of the family is strongly
zero-dimensional if and only if every summand is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_sigma_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hS : Nonempty S) (hX : ∀ s, Nonempty (X s)) :
    IsStronglyZeroDimensional (Σ s, X s) ↔ ∀ s, IsStronglyZeroDimensional (X s) := by
  constructor
  · intro hsum s
    have hsT : IsTychonoff (Σ t, X t) := hsum.2.1
    have hXT : IsTychonoff (X s) := by
      obtain ⟨h1, h2⟩ := isTychonoff_iff.1 hsT
      exact isTychonoff_iff.2
        ⟨(Topology.IsEmbedding.sigmaMk (i := s)).t1Space,
          (Topology.IsEmbedding.sigmaMk (i := s)).isInducing.completelyRegularSpace⟩
    refine (isStronglyZeroDimensional_iff_clopen_between (hX s) hXT).2 ?_
    intro A B hAB
    obtain ⟨F, hF, hF0, hF1⟩ := hAB
    have hsep : CompletelySeparated (Sigma.mk s '' A : Set (Σ t, X t)) (Sigma.mk s '' B) := by
      refine ⟨sigmaGlue s F 0, sigmaGlue_continuous s hF 0, ?_, ?_⟩
      · rintro _ ⟨a, ha, rfl⟩
        rw [sigmaGlue_mk]
        exact hF0 a ha
      · rintro _ ⟨b, hb, rfl⟩
        rw [sigmaGlue_mk]
        exact hF1 b hb
    obtain ⟨U', hU'c, hU'A, hU'B⟩ :=
      (isStronglyZeroDimensional_iff_clopen_between hsum.1 hsT).1 hsum _ _ hsep
    refine ⟨Sigma.mk s ⁻¹' U', hU'c.preimage continuous_sigmaMk, ?_, ?_⟩
    · intro a ha
      show Sigma.mk s a ∈ U'
      exact hU'A (mem_image_of_mem _ ha)
    · intro a ha hb
      have ha' : Sigma.mk s a ∈ U' := ha
      exact hU'B ha' (mem_image_of_mem _ hb)
  · intro h
    have hXne : ∀ s, Nonempty (X s) := fun s => (h s).1
    have hXT : ∀ s, IsTychonoff (X s) := fun s => (h s).2.1
    have hsne : Nonempty (Σ t, X t) := by
      obtain ⟨s0⟩ := hS
      obtain ⟨x0⟩ := hX s0
      exact ⟨⟨s0, x0⟩⟩
    have hsT : IsTychonoff (Σ t, X t) := by
      have hT1 : ∀ t, T1Space (X t) := fun t => (isTychonoff_iff.1 (hXT t)).1
      have hCR : ∀ t, CompletelyRegularSpace (X t) := fun t => (isTychonoff_iff.1 (hXT t)).2
      refine isTychonoff_iff.2 ⟨inferInstance, ⟨fun p K hK hpK => ?_⟩⟩
      obtain ⟨s, y⟩ := p
      have hKs : IsClosed (Sigma.mk s ⁻¹' K : Set (X s)) := hK.preimage continuous_sigmaMk
      obtain ⟨g, hg, hgy, hgK⟩ := (hCR s).completely_regular y _ hKs hpK
      refine ⟨sigmaGlue s g 1, sigmaGlue_continuous s hg 1, ?_, ?_⟩
      · rw [sigmaGlue_mk]
        exact hgy
      · rintro ⟨t, z⟩ hq
        show sigmaGlue s g 1 ⟨t, z⟩ = 1
        by_cases h' : t = s
        · subst h'
          rw [sigmaGlue_mk]
          exact hgK hq
        · exact sigmaGlue_ne h' g 1 z
    refine (isStronglyZeroDimensional_iff_clopen_between hsne hsT).2 ?_
    intro A B hAB
    obtain ⟨G, hG, hG0, hG1⟩ := hAB
    have hloc : ∀ s, ∃ U : Set (X s), IsClopen U ∧ {x : X s | Sigma.mk s x ∈ A} ⊆ U ∧
        U ⊆ {x : X s | Sigma.mk s x ∈ B}ᶜ := by
      intro s
      have hsep : CompletelySeparated {x : X s | Sigma.mk s x ∈ A} {x : X s | Sigma.mk s x ∈ B} := by
        refine ⟨fun x => G (Sigma.mk s x), hG.comp continuous_sigmaMk, ?_, ?_⟩
        · intro x hx
          exact hG0 _ hx
        · intro x hx
          exact hG1 _ hx
      exact (isStronglyZeroDimensional_iff_clopen_between (hXne s) (hXT s)).1 (h s) _ _ hsep
    choose U hUc hUA hUB using hloc
    refine ⟨{p : Σ t, X t | p.2 ∈ U p.1}, isClopen_sigma_of hUc, ?_, ?_⟩
    · rintro ⟨s, x⟩ hx
      show x ∈ U s
      exact hUA s hx
    · rintro ⟨s, x⟩ hx hb
      have hx' : x ∈ U s := hx
      exact hUB s hx' hb

end Engelking
