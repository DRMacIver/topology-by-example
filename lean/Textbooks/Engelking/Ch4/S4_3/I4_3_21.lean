import Engelking.Glossary.Ch4
import Engelking.Ch1.S1_5.I1_5_4
import Engelking.Ch4.S4_3.I4_3_20

open Set Topology

namespace Engelking

universe u

/-- A map with a continuous two-sided inverse is a homeomorphism. -/
private lemma isHomeomorphism_of_inv {P Q : Type*} [TopologicalSpace P] [TopologicalSpace Q]
    (F : P → Q) (G : Q → P) (hF : Continuous F) (hG : Continuous G)
    (hGF : ∀ p, G (F p) = p) (hFG : ∀ q, F (G q) = q) : IsHomeomorphism F :=
  ⟨hF, ⟨fun p p' h => (hGF p).symm.trans ((congrArg G h).trans (hGF p')), fun q => ⟨G q, hFG q⟩⟩,
    G, hGF, hG⟩

/-- The image in `X` of a `G_δ` subset of a `G_δ` subspace `B₀` is a `G_δ` subset of `X`. -/
private lemma isGδ_val_image {X : Type u} [TopologicalSpace X] {B₀ : Set X} (hB₀ : IsGδ B₀)
    {S : Set B₀} (hS : IsGδ S) : IsGδ (Subtype.val '' S) := by
  obtain ⟨U, hU, hSU⟩ := isGδ_iff_eq_iInter_nat.1 hS
  choose V hVo hVU using fun n => (isOpen_induced_iff.1 (hU n))
  have hEq : Subtype.val '' S = B₀ ∩ ⋂ n, V n := by
    ext x
    constructor
    · rintro ⟨b, hb, rfl⟩
      rw [hSU] at hb
      refine ⟨b.2, mem_iInter.2 fun n => ?_⟩
      have h := mem_iInter.1 hb n
      rw [← hVU n] at h
      exact h
    · rintro ⟨hx, hV⟩
      refine ⟨⟨x, hx⟩, ?_, rfl⟩
      rw [hSU]
      refine mem_iInter.2 fun n => ?_
      rw [← hVU n]
      exact mem_iInter.1 hV n
  rw [hEq]
  exact hB₀.inter (IsGδ.iInter_of_isOpen hVo)

/-- If `A ⊆ B ⊆ cl A`, then `A` is dense in `B`. -/
private lemma dense_preimage_val' {X : Type u} [TopologicalSpace X] {A B : Set X}
    (hAB : A ⊆ B) (hB : B ⊆ closure A) : Dense (Subtype.val ⁻¹' A : Set B) := by
  rw [dense_iff_closure_eq, Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image,
    Subtype.image_preimage_coe, inter_eq_right.2 hAB]
  exact eq_univ_of_forall fun x => hB x.2

/-- Core argument of the dense case: two continuous maps which are mutually inverse on dense sets
are inverse to each other on the `G_δ`-set where the composite is defined. -/
private theorem key_lemma {X Y : Type u} [TopologicalSpace X] [T2Space X] [TopologicalSpace Y]
    (A : Set X) (hA : Dense A) (B₀ : Set X) (hAB₀ : A ⊆ B₀) (D₀ : Set Y)
    (F₀ : B₀ → Y) (G₀ : D₀ → X) (hF₀c : Continuous F₀) (hG₀c : Continuous G₀)
    (hAB : ∀ (a : X) (_ha : a ∈ A) (hb : a ∈ B₀),
      ∃ hd : F₀ ⟨a, hb⟩ ∈ D₀, (G₀ ⟨F₀ ⟨a, hb⟩, hd⟩ : X) = a) :
    ∀ (s : B₀) (hs : F₀ s ∈ D₀), (G₀ ⟨F₀ s, hs⟩ : X) = s := by
  set B : Set X := Subtype.val '' (F₀ ⁻¹' D₀ : Set B₀) with hBdef
  have hBB₀ : ∀ x ∈ B, x ∈ B₀ := by
    rintro _ ⟨s, _, rfl⟩
    exact s.2
  have hBD : ∀ x (hx : x ∈ B), F₀ ⟨x, hBB₀ x hx⟩ ∈ D₀ := by
    rintro _ ⟨s, hs, rfl⟩
    exact hs
  let p : B → B₀ := fun x => ⟨x.1, hBB₀ x.1 x.2⟩
  let q : B → D₀ := fun x => ⟨F₀ (p x), hBD x.1 x.2⟩
  have hp : Continuous p := Continuous.subtype_mk continuous_subtype_val (fun x => hBB₀ x.1 x.2)
  have hq : Continuous q := Continuous.subtype_mk (hF₀c.comp hp) (fun x => hBD x.1 x.2)
  have hψ : Continuous (fun x : B => G₀ (q x)) := hG₀c.comp hq
  have hAsub : A ⊆ B := by
    intro a ha
    obtain ⟨hd, -⟩ := hAB a ha (hAB₀ ha)
    exact ⟨⟨a, hAB₀ ha⟩, hd, rfl⟩
  have hBcl : B ⊆ closure A := fun x _ => by
    rw [hA.closure_eq]
    exact mem_univ x
  have hdense : Dense (Subtype.val ⁻¹' A : Set B) := dense_preimage_val' hAsub hBcl
  have hEqA : ∀ a : B, a.1 ∈ A → (G₀ (q a) : X) = a.1 := by
    intro a ha
    obtain ⟨_, h⟩ := hAB a.1 ha (hBB₀ a.1 a.2)
    exact h
  have hEq : (fun x : B => G₀ (q x)) = Subtype.val :=
    Continuous.ext_on hdense hψ continuous_subtype_val (by
      intro a ha
      exact hEqA a ha)
  intro s hs
  exact congrFun hEq ⟨s.1, ⟨s, hs, rfl⟩⟩

/-- The dense case of Lavrentieff's theorem. -/
private theorem dense_case {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : TopologicalSpace.IsCompletelyMetrizableSpace X)
    (hY : TopologicalSpace.IsCompletelyMetrizableSpace Y)
    (A : Set X) (hA : Dense A) (C : Set Y) (hC : Dense C)
    (f : A → C) (g : C → A) (hf : Continuous f) (hg : Continuous g)
    (hgf : ∀ a, g (f a) = a) (hfg : ∀ c, f (g c) = c) :
    ∃ (B : Set X) (D : Set Y), A ⊆ B ∧ C ⊆ D ∧ IsGδ B ∧ IsGδ D ∧
      ∃ F : ↥B → ↥D, IsHomeomorphism F ∧
        ∀ (a : X) (ha : a ∈ A) (hb : a ∈ B),
          ((F ⟨a, hb⟩ : ↥D) : Y) = ((f ⟨a, ha⟩ : ↥C) : Y) := by
  have : T2Space X := by infer_instance
  have : T2Space Y := by infer_instance
  obtain ⟨B₀, hB₀, hAB₀, F₀, hF₀c, hF₀⟩ :=
    exists_gdelta_extension_of_continuous_on_dense X Y hY A hA (fun a => ((f a : C) : Y))
      (continuous_subtype_val.comp hf)
  obtain ⟨D₀, hD₀, hCD₀, G₀, hG₀c, hG₀⟩ :=
    exists_gdelta_extension_of_continuous_on_dense Y X hX C hC (fun c => ((g c : A) : X))
      (continuous_subtype_val.comp hg)
  have hK1 := key_lemma A hA B₀ hAB₀ D₀ F₀ G₀ hF₀c hG₀c (by
    intro a ha hb
    have hfa : F₀ ⟨a, hb⟩ = ((f ⟨a, ha⟩ : C) : Y) := hF₀ ⟨a, ha⟩ hb
    have hmem : F₀ ⟨a, hb⟩ ∈ D₀ := by
      rw [hfa]
      exact hCD₀ (f ⟨a, ha⟩).2
    refine ⟨hmem, ?_⟩
    have h2 : (⟨F₀ ⟨a, hb⟩, hmem⟩ : D₀) = ⟨((f ⟨a, ha⟩ : C) : Y), hCD₀ (f ⟨a, ha⟩).2⟩ :=
      Subtype.ext hfa
    rw [h2, hG₀ (f ⟨a, ha⟩) (hCD₀ (f ⟨a, ha⟩).2)]
    exact congrArg Subtype.val (hgf ⟨a, ha⟩))
  have hK2 := key_lemma C hC D₀ hCD₀ B₀ G₀ F₀ hG₀c hF₀c (by
    intro c hc hd
    have hgc : (G₀ ⟨c, hd⟩ : X) = ((g ⟨c, hc⟩ : A) : X) := hG₀ ⟨c, hc⟩ hd
    have hmem : (G₀ ⟨c, hd⟩ : X) ∈ B₀ := by
      rw [hgc]
      exact hAB₀ (g ⟨c, hc⟩).2
    refine ⟨hmem, ?_⟩
    have h2 : (⟨G₀ ⟨c, hd⟩, hmem⟩ : B₀) = ⟨((g ⟨c, hc⟩ : A) : X), hAB₀ (g ⟨c, hc⟩).2⟩ :=
      Subtype.ext hgc
    rw [h2, hF₀ (g ⟨c, hc⟩) (hAB₀ (g ⟨c, hc⟩).2)]
    exact congrArg Subtype.val (hfg ⟨c, hc⟩))
  set B : Set X := Subtype.val '' (F₀ ⁻¹' D₀ : Set B₀) with hB
  set D : Set Y := Subtype.val '' (G₀ ⁻¹' B₀ : Set D₀) with hD
  have hBB₀ : ∀ x ∈ B, x ∈ B₀ := by
    rintro _ ⟨s, _, rfl⟩
    exact s.2
  have hBD : ∀ x (hx : x ∈ B), F₀ ⟨x, hBB₀ x hx⟩ ∈ D₀ := by
    rintro _ ⟨s, hs, rfl⟩
    exact hs
  have hDB₀ : ∀ y ∈ D, y ∈ D₀ := by
    rintro _ ⟨t, _, rfl⟩
    exact t.2
  have hDB : ∀ y (hy : y ∈ D), G₀ ⟨y, hDB₀ y hy⟩ ∈ B₀ := by
    rintro _ ⟨t, ht, rfl⟩
    exact ht
  have hAsub : A ⊆ B := by
    intro a ha
    have hfa : F₀ ⟨a, hAB₀ ha⟩ = ((f ⟨a, ha⟩ : C) : Y) := hF₀ ⟨a, ha⟩ (hAB₀ ha)
    have hmem : F₀ ⟨a, hAB₀ ha⟩ ∈ D₀ := by
      rw [hfa]
      exact hCD₀ (f ⟨a, ha⟩).2
    exact ⟨⟨a, hAB₀ ha⟩, hmem, rfl⟩
  have hCsub : C ⊆ D := by
    intro c hc
    have hgc : (G₀ ⟨c, hCD₀ hc⟩ : X) = ((g ⟨c, hc⟩ : A) : X) := hG₀ ⟨c, hc⟩ (hCD₀ hc)
    refine ⟨⟨c, hCD₀ hc⟩, ?_, rfl⟩
    show (G₀ ⟨c, hCD₀ hc⟩ : X) ∈ B₀
    rw [hgc]
    exact hAB₀ (g ⟨c, hc⟩).2
  let p : B → B₀ := fun x => ⟨x.1, hBB₀ x.1 x.2⟩
  let q : B → D₀ := fun x => ⟨F₀ (p x), hBD x.1 x.2⟩
  let r : D → D₀ := fun y => ⟨y.1, hDB₀ y.1 y.2⟩
  let s' : D → B₀ := fun y => ⟨G₀ (r y), hDB y.1 y.2⟩
  have kF : ∀ x : B, (G₀ (q x) : X) = x.1 := fun x => hK1 (p x) (hBD x.1 x.2)
  have kG : ∀ y : D, (F₀ (s' y) : Y) = y.1 := fun y => hK2 (r y) (hDB y.1 y.2)
  have hT : ∀ x : B, G₀ (q x) ∈ B₀ := fun x => by
    rw [kF x]
    exact hBB₀ x.1 x.2
  have hS' : ∀ y : D, F₀ (s' y) ∈ D₀ := fun y => by
    rw [kG y]
    exact hDB₀ y.1 y.2
  have hr : Continuous r := Continuous.subtype_mk continuous_subtype_val (fun y => hDB₀ y.1 y.2)
  have hp : Continuous p := Continuous.subtype_mk continuous_subtype_val (fun x => hBB₀ x.1 x.2)
  have hq' : Continuous q := Continuous.subtype_mk (hF₀c.comp hp) (fun x => hBD x.1 x.2)
  have hs'c : Continuous s' := Continuous.subtype_mk (hG₀c.comp hr) (fun y => hDB y.1 y.2)
  let F : B → D := fun x => ⟨((q x : D₀) : Y), ⟨q x, hT x, rfl⟩⟩
  let G : D → B := fun y => ⟨G₀ (r y), ⟨s' y, hS' y, rfl⟩⟩
  have hFc : Continuous F :=
    Continuous.subtype_mk (continuous_subtype_val.comp hq') (fun x => ⟨q x, hT x, rfl⟩)
  have hGc : Continuous G :=
    Continuous.subtype_mk (hG₀c.comp hr) (fun y => ⟨s' y, hS' y, rfl⟩)
  have hGF : ∀ x : B, G (F x) = x := fun x => Subtype.ext (kF x)
  have hFG : ∀ y : D, F (G y) = y := fun y => Subtype.ext (kG y)
  refine ⟨B, D, hAsub, hCsub, ?_, ?_, F, isHomeomorphism_of_inv F G hFc hGc hGF hFG, ?_⟩
  · exact isGδ_val_image hB₀ (IsGδ.preimage hF₀c hD₀)
  · exact isGδ_val_image hD₀ (IsGδ.preimage hG₀c hB₀)
  · intro a ha hb
    exact hF₀ ⟨a, ha⟩ (hAB₀ ha)

/-- Engelking 4.3.21 (Lavrentieff's extension theorem). Between completely metrizable spaces, a
homeomorphism between two arbitrary subspaces extends to a homeomorphism between `G_δ`-supersets of
those subspaces. The extension agrees with the original map on the smaller subspace. -/
theorem exists_gdelta_homeomorphism_extension {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : TopologicalSpace.IsCompletelyMetrizableSpace X)
    (hY : TopologicalSpace.IsCompletelyMetrizableSpace Y)
    (A : Set X) (C : Set Y) (f : ↥A → ↥C) (hf : IsHomeomorphism f) :
    ∃ (B : Set X) (D : Set Y), A ⊆ B ∧ C ⊆ D ∧ IsGδ B ∧ IsGδ D ∧
      ∃ F : ↥B → ↥D, IsHomeomorphism F ∧
        ∀ (a : X) (ha : a ∈ A) (hb : a ∈ B), ((F ⟨a, hb⟩ : ↥D) : Y) = ((f ⟨a, ha⟩ : ↥C) : Y) := by
  obtain ⟨hfc, hfb, g, hgf, hgc⟩ := hf
  have hfg : ∀ c, f (g c) = c := by
    intro c
    obtain ⟨a, rfl⟩ := hfb.2 c
    rw [hgf a]
  have hgf' : ∀ a, g (f a) = a := fun a => hgf a
  have hZ : TopologicalSpace.IsCompletelyMetrizableSpace (closure A) :=
    isClosed_closure.isCompletelyMetrizableSpace
  have hW : TopologicalSpace.IsCompletelyMetrizableSpace (closure C) :=
    isClosed_closure.isCompletelyMetrizableSpace
  set A' : Set (closure A) := Subtype.val ⁻¹' A with hA'def
  set C' : Set (closure C) := Subtype.val ⁻¹' C with hC'def
  have hA' : Dense A' := dense_preimage_val' subset_closure subset_rfl
  have hC' : Dense C' := dense_preimage_val' subset_closure subset_rfl
  have hincA : Continuous (fun x : A' => (⟨x.1.1, x.2⟩ : A)) :=
    Continuous.subtype_mk (continuous_subtype_val.comp continuous_subtype_val) (fun x => x.2)
  have hincC : Continuous (fun y : C' => (⟨y.1.1, y.2⟩ : C)) :=
    Continuous.subtype_mk (continuous_subtype_val.comp continuous_subtype_val) (fun y => y.2)
  let f' : A' → C' := fun x =>
    ⟨⟨((f ⟨x.1.1, x.2⟩ : C) : Y), subset_closure (f ⟨x.1.1, x.2⟩).2⟩, (f ⟨x.1.1, x.2⟩).2⟩
  let g' : C' → A' := fun y =>
    ⟨⟨((g ⟨y.1.1, y.2⟩ : A) : X), subset_closure (g ⟨y.1.1, y.2⟩).2⟩, (g ⟨y.1.1, y.2⟩).2⟩
  have hf' : Continuous f' :=
    Continuous.subtype_mk
      (Continuous.subtype_mk (continuous_subtype_val.comp (hfc.comp hincA))
        (fun x => subset_closure (f ⟨x.1.1, x.2⟩).2))
      (fun x => (f ⟨x.1.1, x.2⟩).2)
  have hg' : Continuous g' :=
    Continuous.subtype_mk
      (Continuous.subtype_mk (continuous_subtype_val.comp (hgc.comp hincC))
        (fun y => subset_closure (g ⟨y.1.1, y.2⟩).2))
      (fun y => (g ⟨y.1.1, y.2⟩).2)
  have hgf'' : ∀ a : A', g' (f' a) = a := by
    intro a
    apply Subtype.ext
    apply Subtype.ext
    show ((g (f ⟨a.1.1, a.2⟩) : A) : X) = a.1.1
    rw [hgf' ⟨a.1.1, a.2⟩]
  have hfg'' : ∀ c : C', f' (g' c) = c := by
    intro c
    apply Subtype.ext
    apply Subtype.ext
    show ((f (g ⟨c.1.1, c.2⟩) : C) : Y) = c.1.1
    rw [hfg ⟨c.1.1, c.2⟩]
  obtain ⟨B', D', hAB', hCD', hB'G, hD'G, F', hF', hF'p⟩ :=
    dense_case hZ hW A' hA' C' hC' f' g' hf' hg' hgf'' hfg''
  obtain ⟨hF'c, hF'b, G', hG'l, hG'c⟩ := hF'
  have hcl : Subtype.val '' B' ⊆ closure A := by
    rintro _ ⟨b, _, rfl⟩
    exact b.2
  have hcl' : Subtype.val '' D' ⊆ closure C := by
    rintro _ ⟨b, _, rfl⟩
    exact b.2
  have memτ : ∀ x : ↥(Subtype.val '' B'), (⟨x.1, hcl x.2⟩ : ↥(closure A)) ∈ B' := by
    rintro ⟨_, b, hb, rfl⟩
    exact hb
  have memσ : ∀ y : ↥(Subtype.val '' D'), (⟨y.1, hcl' y.2⟩ : ↥(closure C)) ∈ D' := by
    rintro ⟨_, b, hb, rfl⟩
    exact hb
  let τ : ↥(Subtype.val '' B') → ↥B' := fun x => ⟨⟨x.1, hcl x.2⟩, memτ x⟩
  let σ : ↥(Subtype.val '' D') → ↥D' := fun y => ⟨⟨y.1, hcl' y.2⟩, memσ y⟩
  have hτ : Continuous τ :=
    Continuous.subtype_mk (Continuous.subtype_mk continuous_subtype_val (fun x => hcl x.2))
      (fun x => memτ x)
  have hσ : Continuous σ :=
    Continuous.subtype_mk (Continuous.subtype_mk continuous_subtype_val (fun y => hcl' y.2))
      (fun y => memσ y)
  let F : ↥(Subtype.val '' B') → ↥(Subtype.val '' D') := fun x =>
    ⟨(F' (τ x)).1.1, (F' (τ x)).1, (F' (τ x)).2, rfl⟩
  let G : ↥(Subtype.val '' D') → ↥(Subtype.val '' B') := fun y =>
    ⟨(G' (σ y)).1.1, (G' (σ y)).1, (G' (σ y)).2, rfl⟩
  have hFc : Continuous F :=
    Continuous.subtype_mk (continuous_subtype_val.comp (continuous_subtype_val.comp (hF'c.comp hτ)))
      (fun x => ⟨(F' (τ x)).1, (F' (τ x)).2, rfl⟩)
  have hGc : Continuous G :=
    Continuous.subtype_mk (continuous_subtype_val.comp (continuous_subtype_val.comp (hG'c.comp hσ)))
      (fun y => ⟨(G' (σ y)).1, (G' (σ y)).2, rfl⟩)
  have hFG' : ∀ s : ↥D', F' (G' s) = s := fun s => by
    obtain ⟨t, rfl⟩ := hF'b.2 s
    rw [hG'l t]
  have hGF2 : ∀ x, G (F x) = x := fun x =>
    Subtype.ext (congrArg (fun t : ↥B' => t.1.1) (hG'l (τ x)))
  have hFG2 : ∀ y, F (G y) = y := fun y =>
    Subtype.ext (congrArg (fun t : ↥D' => t.1.1) (hFG' (σ y)))
  refine ⟨Subtype.val '' B', Subtype.val '' D', ?_, ?_, ?_, ?_, F,
    isHomeomorphism_of_inv F G hFc hGc hGF2 hFG2, ?_⟩
  · intro a ha
    exact ⟨⟨a, subset_closure ha⟩, hAB' (show (⟨a, subset_closure ha⟩ : closure A) ∈ A' from ha), rfl⟩
  · intro c hc
    exact ⟨⟨c, subset_closure hc⟩, hCD' (show (⟨c, subset_closure hc⟩ : closure C) ∈ C' from hc), rfl⟩
  · exact isGδ_val_image isClosed_closure.isGδ hB'G
  · exact isGδ_val_image isClosed_closure.isGδ hD'G
  · intro a ha hb
    exact congrArg Subtype.val (hF'p ⟨a, subset_closure ha⟩ ha (memτ ⟨a, hb⟩))

end Engelking
