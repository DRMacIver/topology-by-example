import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_7.I3_7_1
import Engelking.Ch3.S3_7.I3_7_3
import Engelking.Ch3.S3_7.I3_7_5
import Engelking.Ch3.S3_7.I3_7_6
import Engelking.Ch3.S3_7.I3_7_9
import Engelking.Ch3.S3_7.I3_7_11
import Engelking.Ch3.S3_7.I3_7_14
open Set Topology
namespace Engelking

universe u

/-! Helpers. `Two` is a two-point set carrying the indiscrete topology. It is not `T2`, and its
only open sets are `∅` and the whole space; these facts drive the two counterexamples. -/

private def Two : Type u := ULift.{u} Bool

private def Two.tt : Two := ULift.up true

private def Two.ff : Two := ULift.up false

private instance : TopologicalSpace Two.{u} := ⊤

private instance : IndiscreteTopology Two.{u} := ⟨rfl⟩

private instance : Finite Two.{u} := inferInstanceAs (Finite (ULift.{u} Bool))

private instance : DecidableEq Two.{u} := inferInstanceAs (DecidableEq (ULift.{u} Bool))

private theorem two_tt_ne_ff : Two.tt ≠ Two.ff := by decide

private theorem two_isOpen_eq {U : Set Two} (hU : IsOpen U) {x : Two} (hx : x ∈ U) : U = univ := by
  rcases (IndiscreteTopology.isOpen_iff U).1 hU with h | h
  · subst h
    exact absurd hx (Set.notMem_empty x)
  · exact h

private theorem not_t2_two : ¬ T2Space Two := by
  intro h
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation two_tt_ne_ff
  have hU' : U = univ := two_isOpen_eq hU hxU
  have hV' : V = univ := two_isOpen_eq hV hyV
  have hxV : Two.tt ∈ V := by rw [hV']; exact mem_univ _
  exact Set.disjoint_left.1 hUV hxU hxV

private theorem not_isClosed_singleton_two : ¬ IsClosed ({Two.tt} : Set Two) := by
  intro h
  have ho : IsOpen ({Two.tt}ᶜ : Set Two) := isOpen_compl_iff.2 h
  have hff : Two.ff ∈ ({Two.tt}ᶜ : Set Two) := fun hm => two_tt_ne_ff (Set.mem_singleton_iff.1 hm).symm
  have heq := two_isOpen_eq ho hff
  have htt : Two.tt ∈ ({Two.tt}ᶜ : Set Two) := by rw [heq]; exact mem_univ _
  exact htt (Set.mem_singleton _)

/-- Helper for 3.7.D.almost-perfect-validity: a map from a finite cover by sets `A i` whose
restrictions are almost perfect, and which is continuous, is almost perfect. -/
private theorem isAlmostPerfectMapping_of_cover_pieces {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (k : ℕ) (A : Fin k → Set X) (hcover : ⋃ i, A i = univ)
    (fi : ∀ i : Fin k, A i → Y) (f : X → Y) (hf : ∀ (i : Fin k) (a : A i), f a.1 = fi i a)
    (hfc : Continuous f) (hfi : ∀ i : Fin k, IsAlmostPerfectMapping (fi i)) :
    IsAlmostPerfectMapping f := by
  have hmem : ∀ x : X, ∃ i, x ∈ A i := fun x => by
    have : x ∈ ⋃ i, A i := by rw [hcover]; exact mem_univ x
    exact mem_iUnion.1 this
  refine ⟨⟨hfc, ?_⟩, ?_⟩
  · intro C hC
    have himg : f '' C = ⋃ i, fi i '' (Subtype.val ⁻¹' C) := by
      ext y
      constructor
      · rintro ⟨x, hxC, rfl⟩
        obtain ⟨i, hi⟩ := hmem x
        refine mem_iUnion.2 ⟨i, ⟨⟨x, hi⟩, hxC, ?_⟩⟩
        exact (hf i ⟨x, hi⟩).symm
      · intro hy
        obtain ⟨i, a, ha, rfl⟩ := mem_iUnion.1 hy
        exact ⟨a.1, ha, hf i a⟩
    rw [himg]
    exact isClosed_iUnion_of_finite fun i => (hfi i).1.2 _ (hC.preimage continuous_subtype_val)
  · intro y
    have hset : f ⁻¹' {y} = ⋃ i, Subtype.val '' (fi i ⁻¹' {y}) := by
      ext x
      constructor
      · intro hx
        have hx' : f x = y := hx
        obtain ⟨i, hi⟩ := hmem x
        refine mem_iUnion.2 ⟨i, ⟨⟨x, hi⟩, ?_, rfl⟩⟩
        exact Set.mem_singleton_iff.2 ((hf i ⟨x, hi⟩).symm.trans hx')
      · intro hx
        obtain ⟨i, p, hp, rfl⟩ := mem_iUnion.1 hx
        show f p.1 = y
        rw [hf i p]
        exact hp
    rw [hset]
    exact isCompact_iUnion fun i => ((hfi i).2 y).image continuous_subtype_val

/-- Engelking 3.7.D.almost-perfect-validity. Almost perfect mappings are closed with quasi-compact
fibres. Under the replacements "perfect" to "almost perfect", "compact" to "quasi-compact" and
"Hausdorff space" to "topological space", the projection of a product with a quasi-compact factor
is almost perfect (the almost perfect analogue of 3.7.1). -/
theorem isAlmostPerfectMapping_prod_snd_of_compactSpace {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] [CompactSpace X] :
    IsAlmostPerfectMapping (Prod.snd : X × Y → Y) :=
  isAlmostPerfectMapping_iff_isProperMap.2 isProperMap_snd_of_compactSpace

/-- Engelking 3.7.D.almost-perfect-validity. The almost perfect analogue of 3.7.2: an almost perfect
mapping pulls back quasi-compact subsets to quasi-compact subsets. -/
theorem isCompact_preimage_of_isAlmostPerfectMapping {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsAlmostPerfectMapping f) (Z : Set Y) (hZ : IsCompact Z) :
    IsCompact (f ⁻¹' Z) :=
  (isAlmostPerfectMapping_iff_isProperMap.1 hf).isCompact_preimage hZ

/-- Engelking 3.7.D.almost-perfect-validity. The almost perfect analogue of 3.7.3: a composition of
two almost perfect mappings is almost perfect. -/
theorem isAlmostPerfectMapping_comp {X Y Z : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] {f : X → Y} {g : Y → Z} (hf : IsAlmostPerfectMapping f)
    (hg : IsAlmostPerfectMapping g) : IsAlmostPerfectMapping (g ∘ f) :=
  isAlmostPerfectMapping_iff_isProperMap.2
    ((isAlmostPerfectMapping_iff_isProperMap.1 hg).comp (isAlmostPerfectMapping_iff_isProperMap.1 hf))

/-- Engelking 3.7.D.almost-perfect-validity. The almost perfect analogue of 3.7.5: if `f` and `g`
are continuous, the target `Y` of `f` is Hausdorff, and `g ∘ f` is almost perfect, then `f` and the
restriction of `g` to `f(X)` are almost perfect. The Hausdorff hypothesis on `Y` is kept. -/
theorem isAlmostPerfectMapping_of_comp_of_t2 {X Y Z : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] [TopologicalSpace Z] [T2Space Y] {f : X → Y} {g : Y → Z}
    (hf : Continuous f) (hg : Continuous g) (hgf : IsAlmostPerfectMapping (g ∘ f)) :
    IsAlmostPerfectMapping f ∧ IsAlmostPerfectMapping (fun y : Set.range f => g y.1) := by
  have hgf' := isAlmostPerfectMapping_iff_isProperMap.1 hgf
  have hfp : IsProperMap f := isProperMap_of_comp_of_t2 hf hg hgf'
  refine ⟨isAlmostPerfectMapping_iff_isProperMap.2 hfp, ?_⟩
  have hr : Continuous (Set.rangeFactorization f) := hf.subtype_mk _
  exact isAlmostPerfectMapping_iff_isProperMap.2
    (isProperMap_of_comp_of_surj hr (hg.comp continuous_subtype_val) hgf'
      Set.rangeFactorization_surjective)

/-- Engelking 3.7.D.almost-perfect-validity (the essentiality remark for 3.7.5). Without the
Hausdorff hypothesis on the target, the conclusion of 3.7.5 fails for almost perfect mappings: there
are continuous `f` and `g`, with `g ∘ f` almost perfect and `Y` not Hausdorff, such that `f` or the
restriction of `g` to `f(X)` is not almost perfect. The counterexample is the one referred to by
Exercise 3.7.A(b). -/
theorem exists_not_t2_counterexample_of_comp :
    ∃ (X Y Z : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (_ : TopologicalSpace Z)
      (f : X → Y) (g : Y → Z), Continuous f ∧ Continuous g ∧ IsAlmostPerfectMapping (g ∘ f) ∧
        ¬ T2Space Y ∧
        ¬ (IsAlmostPerfectMapping f ∧ IsAlmostPerfectMapping (fun y : Set.range f => g y.1)) := by
  refine ⟨PUnit.{u+1}, Two, PUnit.{u+1}, inferInstance, inferInstance, inferInstance,
    fun _ => Two.tt, fun _ => PUnit.unit, continuous_const, continuous_const, ?_, not_t2_two, ?_⟩
  · refine ⟨⟨continuous_const, fun A _ => isClosed_discrete _⟩, fun y => (Set.toFinite _).isCompact⟩
  · rintro ⟨hf', _⟩
    have hcl : IsClosed ((fun _ : PUnit.{u+1} => Two.tt) '' univ) := hf'.1.2 univ isClosed_univ
    rw [Set.image_univ, Set.range_const] at hcl
    exact not_isClosed_singleton_two hcl

/-- Engelking 3.7.D.almost-perfect-validity. The almost perfect analogue of 3.7.6, first part: the
restriction of an almost perfect mapping to a closed subset is almost perfect. -/
theorem isAlmostPerfectMapping_restrict_closed {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsAlmostPerfectMapping f) (A : Set X) (hA : IsClosed A) :
    IsAlmostPerfectMapping (fun a : A => f a.1) :=
  isAlmostPerfectMapping_iff_isProperMap.2
    ((isAlmostPerfectMapping_iff_isProperMap.1 hf).restrict hA)

/-- Engelking 3.7.D.almost-perfect-validity. The almost perfect analogue of 3.7.6, second part: the
restriction of an almost perfect mapping `f` to `f⁻¹(B)`, with codomain `B`, is almost perfect for
every subset `B` of the target. -/
theorem isAlmostPerfectMapping_restrict_preimage {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsAlmostPerfectMapping f) (B : Set Y) :
    IsAlmostPerfectMapping (fun x : f ⁻¹' B => (⟨f x.1, x.2⟩ : B)) := by
  refine ⟨isClosedMapping_restrict_preimage_of_isClosedMapping hf.1 B, fun y => ?_⟩
  have hK : IsCompact (f ⁻¹' {y.1}) := hf.2 y.1
  have hsub : f ⁻¹' {y.1} ⊆ f ⁻¹' B := fun x hx => by
    have hfx : f x = y.1 := hx
    show f x ∈ B
    rw [hfx]
    exact y.2
  have hfib : (fun x : f ⁻¹' B => (⟨f x.1, x.2⟩ : B)) ⁻¹' {y} = Subtype.val ⁻¹' (f ⁻¹' {y.1}) := by
    ext x
    exact ⟨fun h => congrArg Subtype.val h, fun h => Subtype.ext h⟩
  rw [hfib]
  refine (Topology.IsEmbedding.subtypeVal.isCompact_iff).2 ?_
  rw [Subtype.image_preimage_coe, inter_eq_right.2 hsub]
  exact hK

/-- Engelking 3.7.D.almost-perfect-validity. The almost perfect analogue of 3.7.7: for a finite
cover of a topological space by sets `A i`, with compatible almost perfect pieces `fi i` and a
continuous combination `f`, the combination is almost perfect. -/
theorem isAlmostPerfectMapping_combination_of_finite_cover {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (k : ℕ) (A : Fin k → Set X) (hcover : ⋃ i, A i = univ)
    (fi : ∀ i : Fin k, A i → Y)
    (hcompat : ∀ (i j : Fin k) (x : X) (hi : x ∈ A i) (hj : x ∈ A j),
      fi i ⟨x, hi⟩ = fi j ⟨x, hj⟩)
    (f : X → Y) (hf : ∀ (i : Fin k) (a : A i), f a.1 = fi i a) (hfc : Continuous f)
    (hfi : ∀ i : Fin k, IsAlmostPerfectMapping (fi i)) :
    IsAlmostPerfectMapping f := by
  -- compatibility is automatic here: the pieces agree with `f` on their domains
  have _hc := hcompat
  exact isAlmostPerfectMapping_of_cover_pieces k A hcover fi f hf hfc hfi

/-- Engelking 3.7.D.almost-perfect-validity. The almost perfect analogue of 3.7.8: for a finite
closed cover or a finite open cover of a topological space, with compatible almost perfect pieces,
the combination (which need not be assumed continuous) is almost perfect. -/
theorem isAlmostPerfectMapping_combination_of_closed_or_open_cover {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (k : ℕ) (A : Fin k → Set X)
    (hcover : ⋃ i, A i = univ) (hco : (∀ i : Fin k, IsClosed (A i)) ∨ (∀ i : Fin k, IsOpen (A i)))
    (fi : ∀ i : Fin k, A i → Y)
    (hcompat : ∀ (i j : Fin k) (x : X) (hi : x ∈ A i) (hj : x ∈ A j),
      fi i ⟨x, hi⟩ = fi j ⟨x, hj⟩)
    (f : X → Y) (hf : ∀ (i : Fin k) (a : A i), f a.1 = fi i a)
    (hfi : ∀ i : Fin k, IsAlmostPerfectMapping (fi i)) :
    IsAlmostPerfectMapping f := by
  have _hc := hcompat
  have hloc : ∀ i : Fin k, ContinuousOn f (A i) := fun i => by
    rw [continuousOn_iff_continuous_domRestrict]
    have : (A i).domRestrict f = fi i := funext fun a => hf i a
    rw [this]
    exact (hfi i).1.1
  have hcont : Continuous f := by
    rcases hco with hcl | hop
    · exact (locallyFinite_of_finite A).continuous hcover hcl hloc
    · exact continuous_of_continuousOn_iUnion_of_isOpen hloc hop hcover
  exact isAlmostPerfectMapping_of_cover_pieces k A hcover fi f hf hcont hfi

/-- Engelking 3.7.D.almost-perfect-validity. The almost perfect analogue of 3.7.9: a Cartesian
product of mappings `f s : X s → Y s`, where every `X s` is nonempty, is almost perfect if and only
if every factor `f s` is almost perfect. -/
theorem isAlmostPerfectMapping_piMap_iff {S : Type u} (X Y : S → Type u)
    [∀ s, TopologicalSpace (X s)] [∀ s, TopologicalSpace (Y s)] (f : ∀ s, X s → Y s)
    (hX : ∀ s, Nonempty (X s)) :
    IsAlmostPerfectMapping (fun x : (∀ s, X s) => fun s => f s (x s)) ↔
      ∀ s, IsAlmostPerfectMapping (f s) := by
  classical
  constructor
  · intro hP s
    -- base point `x0` and its image `d`; the product is `P`
    let x0 : ∀ t, X t := fun t => Classical.choice (hX t)
    let d : ∀ t, Y t := fun t => f t (x0 t)
    have hPc : Continuous (fun x : (∀ t, X t) => fun t => f t (x t)) := hP.1.1
    have hPcl : ∀ A : Set (∀ t, X t), IsClosed A →
        IsClosed ((fun x : (∀ t, X t) => fun t => f t (x t)) '' A) := hP.1.2
    -- the copy of `X s` through `x0`, and the copy of `Y s` through `d`
    have hι : Continuous (fun a : X s => Function.update x0 s a) :=
      (continuous_const (y := x0)).update s continuous_id
    have hη : Continuous (fun b : Y s => Function.update d s b) :=
      (continuous_const (y := d)).update s continuous_id
    have hsq : ∀ a : X s, (fun x : (∀ t, X t) => fun t => f t (x t)) (Function.update x0 s a) =
        Function.update d s (f s a) := by
      intro a
      funext t
      by_cases ht : t = s
      · subst ht
        simp
      · simp [Function.update_of_ne ht, d]
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · -- continuity of `f s`
      have hEval : f s = (fun y : ∀ t, Y t => y s) ∘
          (fun x : (∀ t, X t) => fun t => f t (x t)) ∘ (fun a : X s => Function.update x0 s a) := by
        funext a
        simp
      rw [hEval]
      exact (continuous_apply s).comp (hPc.comp hι)
    · -- closedness: `f s '' C` is the preimage of the closed set `P '' W` under `η`
      intro C hC
      have hW : IsClosed ((fun x : (∀ t, X t) => x s) ⁻¹' C) := hC.preimage (continuous_apply s)
      have hPW := hPcl _ hW
      have heq : f s '' C = (fun b : Y s => Function.update d s b) ⁻¹'
          ((fun x : (∀ t, X t) => fun t => f t (x t)) '' ((fun x : (∀ t, X t) => x s) ⁻¹' C)) := by
        ext y
        constructor
        · rintro ⟨a, ha, rfl⟩
          refine ⟨Function.update x0 s a, ?_, ?_⟩
          · show Function.update x0 s a s ∈ C
            rw [Function.update_self]
            exact ha
          · exact hsq a
        · intro hy
          obtain ⟨w, hw, hwe⟩ := hy
          refine ⟨w s, hw, ?_⟩
          have := congrFun hwe s
          simpa using this
      rw [heq]
      exact hPW.preimage hη
    · -- fibres: `f s ⁻¹' {y}` is the image of the compact fibre of `P` over `update d s y`
      intro y
      have hK : IsCompact ((fun x : (∀ t, X t) => fun t => f t (x t)) ⁻¹'
          {Function.update d s y}) := (isAlmostPerfectMapping_iff_isProperMap.1 hP).isCompact_preimage
            (isCompact_singleton)
      have heq : f s ⁻¹' {y} = (fun x : (∀ t, X t) => x s) ''
          ((fun x : (∀ t, X t) => fun t => f t (x t)) ⁻¹' {Function.update d s y}) := by
        ext a
        constructor
        · intro ha
          have ha' : f s a = y := ha
          refine ⟨Function.update x0 s a, ?_, by simp⟩
          show (fun x : (∀ t, X t) => fun t => f t (x t)) (Function.update x0 s a) =
            Function.update d s y
          rw [hsq a, ha']
        · rintro ⟨w, hw, rfl⟩
          have hw' : (fun x : (∀ t, X t) => fun t => f t (x t)) w = Function.update d s y := hw
          have := congrFun hw' s
          simpa using this
      rw [heq]
      exact hK.image (continuous_apply s)
  · intro h
    exact isAlmostPerfectMapping_iff_isProperMap.2
      (IsProperMap.pi_map fun s => isAlmostPerfectMapping_iff_isProperMap.1 (h s))

/-- Engelking 3.7.D.almost-perfect-validity. The almost perfect analogue of 3.7.11: if the family
`f s : X → Y s` consists of continuous maps, one of them `f s0` is almost perfect, and the targets
`Y s` for `s ≠ s0` are Hausdorff, then the diagonal of the family is almost perfect. The Hausdorff
hypothesis on the targets is kept. -/
theorem isAlmostPerfectMapping_diagonal {S : Type u} {X : Type u} [TopologicalSpace X]
    (Y : S → Type u) [∀ s, TopologicalSpace (Y s)] (f : ∀ s, X → Y s)
    (hf : ∀ s, Continuous (f s)) (s0 : S) (hs0 : IsAlmostPerfectMapping (f s0))
    (hY : ∀ s, s ≠ s0 → T2Space (Y s)) :
    IsAlmostPerfectMapping (fun x : X => fun s => f s x) := by
  classical
  have hPP : IsProperMap (f s0) := isAlmostPerfectMapping_iff_isProperMap.1 hs0
  have hYT2 : ∀ s : {s // s ≠ s0}, T2Space (Y s.1) := fun s => hY s.1 s.2
  have : T2Space (∀ s : {s // s ≠ s0}, Y s.1) := inferInstance
  let g : X → (∀ s : {s // s ≠ s0}, Y s.1) := fun x s => f s.1 x
  have hg : Continuous g := continuous_pi fun s => hf s.1
  -- `x ↦ (x, g x)` is a closed embedding, since its target is Hausdorff.
  have hP : IsClosedEmbedding (fun x : X => (x, g x)) := by
    refine ⟨isEmbedding_graph hg, ?_⟩
    convert hg.isClosed_graph using 1
    ext ⟨a, b⟩
    simp [Function.graph, eq_comm]
  have hQ : IsProperMap (Prod.map (f s0) (id : (∀ s : {s // s ≠ s0}, Y s.1) → _)) :=
    hPP.prodMap isProperMap_id
  let e := Homeomorph.piSplitAt s0 Y
  have hF : diagonalMap f = e.symm ∘ (Prod.map (f s0) id ∘ fun x : X => (x, g x)) := by
    funext x
    ext s
    by_cases hs : s = s0
    · subst hs
      simp [diagonalMap, e, g]
    · simp [diagonalMap, e, g, hs]
  have hproper : IsProperMap (diagonalMap f) := by
    rw [hF]
    exact e.symm.isProperMap.comp (hQ.comp hP.isProperMap)
  exact isAlmostPerfectMapping_iff_isProperMap.2 hproper

/-- Engelking 3.7.D.almost-perfect-validity (the essentiality remark for 3.7.11). Without the
Hausdorff hypothesis on the targets `Y s` for `s ≠ s0`, the diagonal of a family as in 3.7.11 need
not be almost perfect. The counterexample is the one referred to by Exercise 3.7.A(b). -/
theorem exists_not_t2_counterexample_of_diagonal :
    ∃ (S : Type u) (X : Type u) (Y : S → Type u) (_ : TopologicalSpace X)
      (_ : ∀ s, TopologicalSpace (Y s)) (f : ∀ s, X → Y s) (s0 : S),
      (∀ s, Continuous (f s)) ∧ IsAlmostPerfectMapping (f s0) ∧
        ¬ (∀ s, s ≠ s0 → T2Space (Y s)) ∧
        ¬ IsAlmostPerfectMapping (fun x : X => fun s => f s x) := by
  refine ⟨Two, Two, fun _ => Two, inferInstance, fun _ => inferInstance, fun _ => id,
    Two.tt, fun _ => continuous_id, ?_, ?_, ?_⟩
  · exact ⟨⟨continuous_id, fun A hA => by simpa using hA⟩, fun y => (Set.toFinite _).isCompact⟩
  · intro h
    exact not_t2_two (h Two.ff two_tt_ne_ff.symm)
  · rintro hD
    have hcl : IsClosed ((fun x : Two => fun s : Two => x) '' univ) := hD.1.2 univ isClosed_univ
    rw [Set.image_univ] at hcl
    have ho : IsOpen ((Set.range (fun x : Two => fun s : Two => x))ᶜ) := isOpen_compl_iff.2 hcl
    have hcases := (IndiscreteTopology.isOpen_iff _).1 ho
    have hmem : (fun s : Two => Two.tt) ∈ Set.range (fun x : Two => fun s : Two => x) :=
      ⟨Two.tt, rfl⟩
    have hnot : (fun s : Two => s) ∉ Set.range (fun x : Two => fun s : Two => x) := by
      rintro ⟨x, hx⟩
      have h1 : x = Two.tt := congrFun hx Two.tt
      have h2 : x = Two.ff := congrFun hx Two.ff
      exact two_tt_ne_ff (h1.symm.trans h2)
    rcases hcases with h | h
    · have hp : (fun s : Two => s) ∈ (Set.range (fun x : Two => fun s : Two => x))ᶜ := hnot
      rw [h] at hp
      exact hp
    · have hm : (fun s : Two => Two.tt) ∈ (Set.range (fun x : Two => fun s : Two => x))ᶜ := by
        rw [h]; exact mem_univ _
      exact hm hmem

/-- Engelking 3.7.D.almost-perfect-validity. The almost perfect analogue of 3.7.14: for a
continuous map `f : X → Z` on a topological space `X`, the following are equivalent: `f` is almost
perfect; for every topological space `Y` the product `f × id_Y` is almost perfect; for every
topological space `Y` the product `f × id_Y` is closed. -/
theorem tfae_isAlmostPerfectMapping_prodMap_id {X Z : Type u} [TopologicalSpace X]
    [TopologicalSpace Z] (f : X → Z) (hf : Continuous f) :
    List.TFAE
      [ IsAlmostPerfectMapping f,
        ∀ (Y : Type u) [TopologicalSpace Y],
          IsAlmostPerfectMapping (fun p : X × Y => (f p.1, p.2)),
        ∀ (Y : Type u) [TopologicalSpace Y],
          IsClosedMapping (fun p : X × Y => (f p.1, p.2)) ] := by
  tfae_have 1 → 2 := fun h Y _ =>
    isAlmostPerfectMapping_iff_isProperMap.2
      ((isAlmostPerfectMapping_iff_isProperMap.1 h).prodMap isProperMap_id)
  tfae_have 2 → 3 := fun h Y _ => (h Y).1
  tfae_have 3 → 1 := fun h => by
    have hp : IsProperMap f := isProperMap_iff_isClosedMap_ultrafilter.2 ⟨hf, (h (Ultrafilter X)).2⟩
    exact isAlmostPerfectMapping_iff_isProperMap.2 hp
  tfae_finish

end Engelking
