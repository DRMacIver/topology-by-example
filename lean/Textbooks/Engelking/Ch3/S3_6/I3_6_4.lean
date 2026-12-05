import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-! Helper lemmas (all private). The idea: the graph closure of `x ↦ (K₁.c x, K₂.c x)` in `K₁.Y × K₂.Y`
gives the points of the two compactifications which must correspond. -/

/-- Helper: if `K` is a compactification of `X` then the infinite-density case gives a map to the top
compactification class via the graph closure in `K.Y × I`, so any continuous `g : X → I` extends over `K.Y`. -/
private theorem exists_extension_of_top {X : Type u} [TopologicalSpace X]
    (hd : Cardinal.aleph0 ≤ density X) (K : Compactification X) (hK : InTychonoffCube K)
    (htop : IsTop (classOf K hK)) (g : X → unitInterval) (hg : Continuous g) :
    ∃ F : K.Y → unitInterval, Continuous F ∧ ∀ x : X, F (K.c x) = g x := by
  set m : Cardinal.{u} := (2 : Cardinal.{u}) ^ density X with hm_def
  have hm : Cardinal.aleph0 ≤ m := le_trans hd (Cardinal.cantor _).le
  set T : Type u := m.out with hT_def
  have hT : Cardinal.mk T = m := Cardinal.mk_out m
  have hTinf : Cardinal.aleph0 ≤ Cardinal.mk T := hT ▸ hm
  have hOpt : Cardinal.mk (Option T) = Cardinal.mk T := by
    rw [Cardinal.mk_option, Cardinal.add_one_eq hTinf]
  obtain ⟨ψ⟩ := Cardinal.eq.1 hOpt
  obtain ⟨e, he⟩ := id hK
  -- reindexing: (T → I) × I ≃ₜ (T → I)
  let A : ((T → unitInterval) × unitInterval) ≃ₜ (Option T → unitInterval) :=
    ((Homeomorph.sumArrowHomeomorphProdArrow.trans
        (Homeomorph.prodCongr (Homeomorph.refl _)
          (Homeomorph.funUnique PUnit.{u+1} unitInterval))).symm).trans
      (Homeomorph.piCongrLeft (Y := fun _ : Option T => unitInterval)
        (Equiv.optionEquivSumPUnit.{u, u} T).symm)
  let Φ : ((T → unitInterval) × unitInterval) ≃ₜ (T → unitInterval) :=
    A.trans (Homeomorph.piCongrLeft (Y := fun _ : T => unitInterval) ψ)
  let emb : K.Y × unitInterval → (T → unitInterval) := fun p => Φ (e p.1, p.2)
  have hemb : IsEmbedding emb := by
    have h2 : IsEmbedding (Prod.map e (id : unitInterval → unitInterval)) :=
      he.prodMap Topology.IsEmbedding.id
    exact Φ.isEmbedding.comp h2
  let g' : X → K.Y × unitInterval := fun x => (K.c x, g x)
  have hg'_emb : IsEmbedding g' := by
    refine ⟨?_, fun x y hxy => K.isEmbedding.injective (congrArg Prod.fst hxy)⟩
    exact IsInducing.of_comp (K.isEmbedding.continuous.prodMk hg) continuous_fst
      K.isEmbedding.toIsInducing
  let S : Set (K.Y × unitInterval) := Set.range g'
  have : CompactSpace (closure S) := isCompact_iff_compactSpace.1 isClosed_closure.isCompact
  have hcod : ∀ x : X, g' x ∈ closure S := fun x => subset_closure ⟨x, rfl⟩
  have hG_dense : DenseRange (Set.codRestrict g' (closure S) hcod) := by
    intro z
    rw [closure_subtype]
    have himg : Subtype.val '' range (Set.codRestrict g' (closure S) hcod) = S := by
      ext w
      constructor
      · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
        exact ⟨x, rfl⟩
      · rintro ⟨x, rfl⟩
        exact ⟨_, ⟨x, rfl⟩, rfl⟩
    rw [himg]
    exact z.2
  let G : Compactification X :=
    { Y := closure S
      c := Set.codRestrict g' (closure S) hcod
      isEmbedding := hg'_emb.codRestrict (closure S) hcod
      dense := hG_dense }
  have hG_cube : InTychonoffCube G :=
    ⟨fun p => emb p.1, hemb.comp Topology.IsEmbedding.subtypeVal⟩
  have hle : classOf G hG_cube ≤ classOf K hK := htop _
  obtain ⟨φ, hφc, hφ⟩ := (classOf_le_classOf_iff hG_cube hK).1 hle
  refine ⟨fun y => (φ y).1.2, ?_, fun x => ?_⟩
  · exact continuous_snd.comp (continuous_subtype_val.comp hφc)
  · have := congrArg (fun q : closure S => q.1.2) (hφ x)
    exact this

/-- Helper: for `y ∈ K₁.Y`, `(y, q) ∈ closure graph` gives the neighbourhood property. -/
private theorem exists_of_mem_closure_graph {X : Type u} [TopologicalSpace X]
    (K₁ K₂ : Compactification X) {y : K₁.Y} {q : K₂.Y}
    (h : (y, q) ∈ closure (Set.range fun x : X => (K₁.c x, K₂.c x)))
    (W : Set K₁.Y) (V : Set K₂.Y) (hW : IsOpen W) (hV : IsOpen V) (hyW : y ∈ W) (hqV : q ∈ V) :
    ∃ x : X, K₁.c x ∈ W ∧ K₂.c x ∈ V := by
  obtain ⟨z, hzO, x, rfl⟩ := mem_closure_iff.1 h (W ×ˢ V) (hW.prod hV) (mk_mem_prod hyW hqV)
  exact ⟨x, hzO.1, hzO.2⟩

/-- Helper: if `K₁` has the closure property, a point `y` of `K₁.Y` cannot be approached by two
distinct points `q₁ ≠ q₂` of `K₂.Y` in the sense of the graph. -/
private theorem eq_of_nbhd_cond {X : Type u} [TopologicalSpace X] (K₁ K₂ : Compactification X)
    (hP : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      Disjoint (closure (K₁.c '' A)) (closure (K₁.c '' B)))
    {y : K₁.Y} {q₁ q₂ : K₂.Y}
    (h₁ : ∀ (W : Set K₁.Y) (V : Set K₂.Y), IsOpen W → IsOpen V → y ∈ W → q₁ ∈ V →
      ∃ x : X, K₁.c x ∈ W ∧ K₂.c x ∈ V)
    (h₂ : ∀ (W : Set K₁.Y) (V : Set K₂.Y), IsOpen W → IsOpen V → y ∈ W → q₂ ∈ V →
      ∃ x : X, K₁.c x ∈ W ∧ K₂.c x ∈ V) :
    q₁ = q₂ := by
  by_contra hne
  obtain ⟨V₁, hq₁, hV₁, V₂, hq₂, hV₂, hdisj⟩ := exists_open_nhds_disjoint_closure hne
  have hc₁ : IsClosed (K₂.c ⁻¹' closure V₁) :=
    isClosed_closure.preimage K₂.isEmbedding.continuous
  have hc₂ : IsClosed (K₂.c ⁻¹' closure V₂) :=
    isClosed_closure.preimage K₂.isEmbedding.continuous
  have hdS : Disjoint (K₂.c ⁻¹' closure V₁) (K₂.c ⁻¹' closure V₂) := hdisj.preimage K₂.c
  have hd := hP _ _ hc₁ hc₂ hdS
  have hp₁ : y ∈ closure (K₁.c '' (K₂.c ⁻¹' closure V₁)) := by
    rw [mem_closure_iff]
    intro W hW hyW
    obtain ⟨x, hxW, hxV⟩ := h₁ W V₁ hW hV₁ hyW hq₁
    exact ⟨K₁.c x, hxW, x, subset_closure hxV, rfl⟩
  have hp₂ : y ∈ closure (K₁.c '' (K₂.c ⁻¹' closure V₂)) := by
    rw [mem_closure_iff]
    intro W hW hyW
    obtain ⟨x, hxW, hxV⟩ := h₂ W V₂ hW hV₂ hyW hq₂
    exact ⟨K₁.c x, hxW, x, subset_closure hxV, rfl⟩
  exact Set.disjoint_left.1 hd hp₁ hp₂

/-! ## The three theorems of 3.6.4 -/

/-- Engelking 3.6.4. In a normal space `X`, two disjoint closed sets keep disjoint closures in the
Čech–Stone compactification `βX`, which is the largest compactification in `C(X)`. Here `βX` is given as a
compactification `K` in the Tychonoff cube whose class is the top element of `C(X)` (3.6.D.Cech-Stone). -/
theorem disjoint_closure_image_beta_of_normal {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (K : Compactification X) (hK : InTychonoffCube K)
    (htop : IsTop (classOf K hK)) (A B : Set X) (hA : IsClosed A) (hB : IsClosed B)
    (hAB : Disjoint A B) :
    Disjoint (closure (K.c '' A)) (closure (K.c '' B)) := by
  have : T2Space X := K.isEmbedding.t2Space
  by_cases hfin : Finite X
  · -- finite case: the images are finite, hence closed, and disjoint
    have := hfin
    have hcl : ∀ C : Set X, closure (K.c '' C) = K.c '' C := fun C =>
      ((Set.toFinite C).image K.c).isClosed.closure_eq
    rw [hcl A, hcl B]
    exact (Set.disjoint_image_iff K.isEmbedding.injective).2 hAB
  · -- infinite case: the density is infinite, and we use Urysohn plus the top property
    have hd : Cardinal.aleph0 ≤ density X := by
      by_contra hlt
      have hlt' : density X < Cardinal.aleph0 := not_le.1 hlt
      obtain ⟨D, hDd, hDmk⟩ := exists_dense_mk_eq_density (X := X)
      have hDfin : D.Finite := Cardinal.lt_aleph0_iff_set_finite.1 (by rw [hDmk]; exact hlt')
      have hDcl : closure D = D := hDfin.isClosed.closure_eq
      have hu : (univ : Set X) = D := by
        rw [← hDd.closure_eq]
        exact hDcl
      have hUfin : (univ : Set X).Finite := by
        rw [hu]
        exact hDfin
      exact hfin (Set.finite_univ_iff.1 hUfin)
    have : NormalSpace X := (isNormalSpace_iff.1 hX).2
    obtain ⟨f, hf0, hf1, hfI⟩ := exists_continuous_zero_one_of_isClosed hA hB hAB
    let g : X → unitInterval := fun x => ⟨f x, hfI x⟩
    have hg : Continuous g := Continuous.subtype_mk f.continuous _
    obtain ⟨F, hFc, hF⟩ := exists_extension_of_top hd K hK htop g hg
    have hA' : closure (K.c '' A) ⊆ F ⁻¹' {0} := by
      refine closure_minimal ?_ (isClosed_singleton.preimage hFc)
      rintro _ ⟨a, ha, rfl⟩
      show F (K.c a) = 0
      rw [hF a]
      exact Subtype.ext (by simpa [g] using hf0 ha)
    have hB' : closure (K.c '' B) ⊆ F ⁻¹' {1} := by
      refine closure_minimal ?_ (isClosed_singleton.preimage hFc)
      rintro _ ⟨b, hb, rfl⟩
      show F (K.c b) = 1
      rw [hF b]
      exact Subtype.ext (by simpa [g] using hf1 hb)
    refine Set.disjoint_left.2 fun y hy1 hy2 => ?_
    have h1 : F y = 0 := hA' hy1
    have h2 : F y = 1 := hB' hy2
    exact zero_ne_one (h1.symm.trans h2)

/-- Engelking 3.6.4. If a compactification `α X` of a Tychonoff space `X` has the property that every two
disjoint closed subsets of `X` have disjoint closures in `αX`, then `X` is normal. -/
theorem isNormalSpace_of_disjoint_closures {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (α : Compactification X)
    (hα : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      Disjoint (closure (α.c '' A)) (closure (α.c '' B))) :
    IsNormalSpace X := by
  have : T2Space X := α.isEmbedding.t2Space
  have _ := hX
  unfold IsNormalSpace
  refine ⟨inferInstance, fun A B hA hB hAB => ?_⟩
  have hdisj : Disjoint (closure (α.c '' A)) (closure (α.c '' B)) :=
    hα A B hA hB (Set.disjoint_iff_inter_eq_empty.2 hAB)
  obtain ⟨V, W, hV, hW, hcA, hcB, hVW⟩ :=
    NormalSpace.normal _ _ isClosed_closure isClosed_closure hdisj
  refine ⟨α.c ⁻¹' V, α.c ⁻¹' W, hV.preimage α.isEmbedding.continuous,
    hW.preimage α.isEmbedding.continuous, ?_, ?_, ?_⟩
  · intro a ha
    exact hcA (subset_closure ⟨a, ha, rfl⟩)
  · intro b hb
    exact hcB (subset_closure ⟨b, hb, rfl⟩)
  · exact Set.disjoint_iff_inter_eq_empty.1 (hVW.preimage α.c)

/-- Engelking 3.6.4. Under the same hypotheses, a compactification `α X` of a Tychonoff space `X` with the
property that every two disjoint closed subsets of `X` have disjoint closures in `αX` is equivalent to the
Čech–Stone compactification `βX`. Here `βX` is given as a compactification `B` in the Tychonoff cube whose
class is the top element of `C(X)`. -/
theorem compactificationEquiv_beta_of_disjoint_closures {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (α : Compactification X)
    (hα : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      Disjoint (closure (α.c '' A)) (closure (α.c '' B)))
    (B : Compactification X) (hB : InTychonoffCube B) (htop : IsTop (classOf B hB)) :
    CompactificationEquiv α B := by
  have hN : IsNormalSpace X := isNormalSpace_of_disjoint_closures hX α hα
  have hβ : ∀ A₁ A₂ : Set X, IsClosed A₁ → IsClosed A₂ → Disjoint A₁ A₂ →
      Disjoint (closure (B.c '' A₁)) (closure (B.c '' A₂)) :=
    fun A₁ A₂ h₁ h₂ h₃ => disjoint_closure_image_beta_of_normal hN B hB htop A₁ A₂ h₁ h₂ h₃
  -- the closure of the graph of the identity on X
  set S : Set (α.Y × B.Y) := Set.range (fun x : X => (α.c x, B.c x)) with hS
  have hSmem : ∀ x : X, (α.c x, B.c x) ∈ closure S := fun x => subset_closure ⟨x, rfl⟩
  have hΓc : IsCompact (closure S) := isClosed_closure.isCompact
  have : CompactSpace (closure S) := isCompact_iff_compactSpace.1 hΓc
  -- surjectivity of the two projections
  have hsurj1 : ∀ y : α.Y, ∃ p : closure S, p.1.1 = y := by
    have hcl : IsClosed (Prod.fst '' closure S) := (hΓc.image continuous_fst).isClosed
    have hsub : range α.c ⊆ Prod.fst '' closure S := by
      rintro _ ⟨x, rfl⟩
      exact ⟨_, hSmem x, rfl⟩
    have hall : closure (range α.c) ⊆ Prod.fst '' closure S := closure_minimal hsub hcl
    intro y
    have hy : y ∈ closure (range α.c) := by
      rw [α.dense.closure_range]
      exact mem_univ y
    obtain ⟨p, hp, hpy⟩ := hall hy
    exact ⟨⟨p, hp⟩, hpy⟩
  have hsurj2 : ∀ z : B.Y, ∃ p : closure S, p.1.2 = z := by
    have hcl : IsClosed (Prod.snd '' closure S) := (hΓc.image continuous_snd).isClosed
    have hsub : range B.c ⊆ Prod.snd '' closure S := by
      rintro _ ⟨x, rfl⟩
      exact ⟨_, hSmem x, rfl⟩
    have hall : closure (range B.c) ⊆ Prod.snd '' closure S := closure_minimal hsub hcl
    intro z
    have hz : z ∈ closure (range B.c) := by
      rw [B.dense.closure_range]
      exact mem_univ z
    obtain ⟨p, hp, hpz⟩ := hall hz
    exact ⟨⟨p, hp⟩, hpz⟩
  -- injectivity of the two projections
  have hinj1 : ∀ p q : closure S, p.1.1 = q.1.1 → p = q := by
    intro p q hpq
    have hp : (p.1.1, p.1.2) ∈ closure S := p.2
    have hq : (p.1.1, q.1.2) ∈ closure S := by
      rw [hpq]
      exact q.2
    have heq := eq_of_nbhd_cond α B hα (y := p.1.1) (q₁ := p.1.2) (q₂ := q.1.2)
      (fun W V hW' hV' hyW hqV => exists_of_mem_closure_graph α B hp W V hW' hV' hyW hqV)
      (fun W V hW' hV' hyW hqV => exists_of_mem_closure_graph α B hq W V hW' hV' hyW hqV)
    exact Subtype.ext (Prod.ext hpq heq)
  have hinj2 : ∀ p q : closure S, p.1.2 = q.1.2 → p = q := by
    intro p q hpq
    have hp : (p.1.1, p.1.2) ∈ closure S := p.2
    have hq : (q.1.1, p.1.2) ∈ closure S := by
      rw [hpq]
      exact q.2
    have heq := eq_of_nbhd_cond B α hβ (y := p.1.2) (q₁ := p.1.1) (q₂ := q.1.1)
      (fun W V hW' hV' hyW hqV => by
        obtain ⟨x, hxα, hxB⟩ := exists_of_mem_closure_graph α B hp V W hV' hW' hqV hyW
        exact ⟨x, hxB, hxα⟩)
      (fun W V hW' hV' hyW hqV => by
        obtain ⟨x, hxα, hxB⟩ := exists_of_mem_closure_graph α B hq V W hV' hW' hqV hyW
        exact ⟨x, hxB, hxα⟩)
    exact Subtype.ext (Prod.ext heq hpq)
  -- the two projections are homeomorphisms
  let e1 : closure S ≃ α.Y := Equiv.ofBijective (fun p => p.1.1)
    ⟨fun p q h => hinj1 p q h, fun y => hsurj1 y⟩
  let e2 : closure S ≃ B.Y := Equiv.ofBijective (fun p => p.1.2)
    ⟨fun p q h => hinj2 p q h, fun z => hsurj2 z⟩
  let h1 : closure S ≃ₜ α.Y :=
    Continuous.homeoOfEquivCompactToT2 (f := e1) (continuous_fst.comp continuous_subtype_val)
  let h2 : closure S ≃ₜ B.Y :=
    Continuous.homeoOfEquivCompactToT2 (f := e2) (continuous_snd.comp continuous_subtype_val)
  refine ⟨h1.symm.trans h2, fun x => ?_⟩
  have hx : h1.symm (α.c x) = ⟨(α.c x, B.c x), hSmem x⟩ := by
    rw [Homeomorph.symm_apply_eq]
    rfl
  show h2 (h1.symm (α.c x)) = B.c x
  rw [hx]
  rfl

end Engelking
