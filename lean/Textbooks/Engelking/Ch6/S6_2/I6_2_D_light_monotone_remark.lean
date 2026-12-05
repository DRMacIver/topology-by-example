import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u v

/-! ## Auxiliary facts

The third statement is proved by hand (Theorem 6.2.22 is not imported: it comes later in the book). The
construction is the quotient of `X` by the decomposition of the fibres into components (glossary
`FiberComponentSpace`). The fibres of the quotient map are the components of fibres of `f`, hence connected.
Zero-dimensionality of the fibres over `Y` is obtained from clopen separations inside the compact fibres of `f`,
pushed down through the closedness of `f`. -/

section Aux

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

private lemma perfect_t2 {f : X → Y} (hf : IsPerfectMapping f) : T2Space X := hf.1

private lemma perfect_cont {f : X → Y} (hf : IsPerfectMapping f) : Continuous f :=
  (hf.2.1 : Continuous f ∧ ∀ A : Set X, IsClosed A → IsClosed (f '' A)).1

private lemma perfect_closed {f : X → Y} (hf : IsPerfectMapping f) :
    ∀ A : Set X, IsClosed A → IsClosed (f '' A) :=
  (hf.2.1 : Continuous f ∧ ∀ A : Set X, IsClosed A → IsClosed (f '' A)).2

private lemma perfect_compact {f : X → Y} (hf : IsPerfectMapping f) (y : Y) :
    IsCompact (f ⁻¹' {y}) :=
  hf.2.2 y

private lemma fiber_compactSpace {f : X → Y} (hf : IsPerfectMapping f) (y : Y) :
    CompactSpace ↥(f ⁻¹' {y}) :=
  isCompact_iff_compactSpace.1 (perfect_compact hf y)

/-- The fibre-component class of a point is closed in `X`. -/
private lemma isClosed_fiberComponentIn {f : X → Y} (hf : IsPerfectMapping f) (x : X) :
    IsClosed (connectedComponentIn (f ⁻¹' {f x}) x) := by
  have := perfect_t2 hf
  have := fiber_compactSpace hf (f x)
  have hx : x ∈ f ⁻¹' {f x} := Set.mem_singleton (f x)
  rw [connectedComponentIn_eq_image hx]
  exact ((isClosed_connectedComponent (x := (⟨x, hx⟩ : ↥(f ⁻¹' {f x})))).isCompact.image
    continuous_subtype_val).isClosed

/-- The quotient map onto the fibre-component space. -/
private abbrev qmk (f : X → Y) : X → FiberComponentSpace f :=
  Quotient.mk (fiberComponentSetoid f)

omit [TopologicalSpace Y] in
private lemma continuous_qmk (f : X → Y) : Continuous (qmk f) :=
  continuous_quotient_mk'

/-- The induced map from the fibre-component space to `Y`. -/
private def qlift (f : X → Y) : FiberComponentSpace f → Y :=
  Quotient.lift f (fun _ _ hab => (fiberComponentRel_fiber f hab).symm)

omit [TopologicalSpace Y] in
private lemma qmk_preimage {f : X → Y} (x : X) :
    qmk f ⁻¹' {qmk f x} = connectedComponentIn (f ⁻¹' {f x}) x := by
  ext x'
  rw [Set.mem_preimage, Set.mem_singleton_iff, Quotient.eq]
  exact ⟨fun h => fiberComponentRel_symm f h, fun h => fiberComponentRel_symm f h⟩

omit [TopologicalSpace Y] in
private lemma isMonotone_qmk (f : X → Y) : IsMonotoneMapping (qmk f) := by
  unfold IsMonotoneMapping
  refine ⟨continuous_qmk f, fun z => ?_⟩
  refine Quotient.inductionOn z (fun x => ?_)
  rw [qmk_preimage]
  exact isPreconnected_connectedComponentIn

private lemma continuous_qlift {f : X → Y} (hf : IsPerfectMapping f) : Continuous (qlift f) :=
  (perfect_cont hf).quotient_lift (fun _ _ hab => (fiberComponentRel_fiber f hab).symm)

-- Saturated sets are exactly the preimages of their images under the quotient map.
omit [TopologicalSpace Y] in
private lemma preimage_image_qmk {f : X → Y} {V : Set X}
    (hV : ∀ v ∈ V, ∀ x', fiberComponentRel f v x' → x' ∈ V) :
    qmk f ⁻¹' (qmk f '' V) = V := by
  ext x
  constructor
  · rintro ⟨v, hv, hvx⟩
    exact hV v hv x (Quotient.exact hvx)
  · intro hx
    exact ⟨x, hx, rfl⟩

-- A connected set around a point of a clopen decomposition of a fibre stays on the same side.
omit [TopologicalSpace Y] in
private lemma sat_of_clopen {f : X → Y} {A B : Set X} {W : Set Y} (hA : IsOpen A) (hB : IsOpen B)
    (hAB : Disjoint A B) (hsub : f ⁻¹' W ⊆ A ∪ B) {v : X} (hvA : v ∈ A) (hvW : f v ∈ W) :
    ∀ x', fiberComponentRel f v x' → x' ∈ A := by
  intro x' hr
  have hsubF : connectedComponentIn (f ⁻¹' {f v}) v ⊆ A := by
    refine IsPreconnected.subset_left_of_subset_union hA hB hAB ?_ ?_ isPreconnected_connectedComponentIn
    · intro a ha
      apply hsub
      show f a ∈ W
      have h1 : f a = f v := connectedComponentIn_subset _ _ ha
      rw [h1]
      exact hvW
    · exact ⟨v, mem_connectedComponentIn (Set.mem_singleton (f v)), hvA⟩
  exact hsubF (show x' ∈ connectedComponentIn (f ⁻¹' {f v}) v from hr)

/-- Clopen decomposition of a compact fibre around the component of `x0` inside an open saturated set. -/
private lemma exists_clopen_in_fiber {f : X → Y} (hf : IsPerfectMapping f) {x0 : X} {U : Set X}
    (hU : IsOpen U) (hsat : ∀ x ∈ U, ∀ x', fiberComponentRel f x x' → x' ∈ U) (hx0 : x0 ∈ U) :
    ∃ K : Set X, K ⊆ f ⁻¹' {f x0} ∧ x0 ∈ K ∧ K ⊆ U ∧ IsCompact K ∧ IsCompact (f ⁻¹' {f x0} \ K) := by
  have := perfect_t2 hf
  have := fiber_compactSpace hf (f x0)
  have hx0F : x0 ∈ f ⁻¹' {f x0} := Set.mem_singleton (f x0)
  let x0' : ↥(f ⁻¹' {f x0}) := ⟨x0, hx0F⟩
  have hU' : IsOpen (Subtype.val ⁻¹' U : Set ↥(f ⁻¹' {f x0})) := hU.preimage continuous_subtype_val
  have hcc' : connectedComponent x0' ⊆ (Subtype.val ⁻¹' U : Set ↥(f ⁻¹' {f x0})) := by
    intro w hw
    have hw' : (w : X) ∈ connectedComponentIn (f ⁻¹' {f x0}) x0 := by
      rw [connectedComponentIn_eq_image hx0F]
      exact ⟨w, hw, rfl⟩
    exact hsat x0 hx0 w hw'
  have hdisj : Disjoint (Subtype.val ⁻¹' U : Set ↥(f ⁻¹' {f x0}))ᶜ
      (⋂ s : {s : Set ↥(f ⁻¹' {f x0}) // IsClopen s ∧ x0' ∈ s}, s.1) := by
    rw [← connectedComponent_eq_iInter_isClopen x0']
    exact Set.disjoint_left.2 fun w hw hw' => hw (hcc' hw')
  have : Nonempty {s : Set ↥(f ⁻¹' {f x0}) // IsClopen s ∧ x0' ∈ s} :=
    ⟨⟨Set.univ, isClopen_univ, Set.mem_univ _⟩⟩
  have hdir : Directed (· ⊇ ·)
      (fun s : {s : Set ↥(f ⁻¹' {f x0}) // IsClopen s ∧ x0' ∈ s} => s.1) := by
    intro s1 s2
    exact ⟨⟨s1.1 ∩ s2.1, s1.2.1.inter s2.2.1, ⟨s1.2.2, s2.2.2⟩⟩, Set.inter_subset_left,
      Set.inter_subset_right⟩
  obtain ⟨i, hi⟩ := IsCompact.elim_directed_family_closed hU'.isClosed_compl.isCompact
    (fun s : {s : Set ↥(f ⁻¹' {f x0}) // IsClopen s ∧ x0' ∈ s} => s.1) (fun s => s.2.1.isClosed)
    hdisj hdir
  have hsub : i.1 ⊆ (Subtype.val ⁻¹' U : Set ↥(f ⁻¹' {f x0})) := disjoint_compl_left_iff_subset.1 hi
  have hiC : IsClopen i.1 := i.2.1
  have hKc : IsCompact (Subtype.val '' i.1) := (hiC.isClosed.isCompact).image continuous_subtype_val
  have hdiff : f ⁻¹' {f x0} \ Subtype.val '' i.1 = Subtype.val '' i.1ᶜ := by
    ext w
    constructor
    · rintro ⟨hwF, hwK⟩
      exact ⟨⟨w, hwF⟩, fun hm => hwK ⟨_, hm, rfl⟩, rfl⟩
    · rintro ⟨w', hw', rfl⟩
      refine ⟨w'.2, ?_⟩
      rintro ⟨k, hk, hkeq⟩
      obtain rfl : k = w' := Subtype.ext hkeq
      exact hw' hk
  have hLc : IsCompact (f ⁻¹' {f x0} \ Subtype.val '' i.1) := by
    rw [hdiff]
    exact (hiC.compl.isClosed.isCompact).image continuous_subtype_val
  refine ⟨Subtype.val '' i.1, ?_, ⟨x0', i.2.2, rfl⟩, ?_, hKc, hLc⟩
  · rintro _ ⟨w, -, rfl⟩
    exact w.2
  · rintro _ ⟨w, hw, rfl⟩
    exact hsub hw

/-- Separation of the clopen piece from its complement in the fibre, pushed through the closed map `f`. -/
private lemma exists_separation {f : X → Y} (hf : IsPerfectMapping f) {x0 : X} {U : Set X}
    (hU : IsOpen U) (hsat : ∀ x ∈ U, ∀ x', fiberComponentRel f x x' → x' ∈ U) (hx0 : x0 ∈ U) :
    ∃ W1 W2 : Set X, ∃ W : Set Y, IsOpen W1 ∧ IsOpen W2 ∧ Disjoint W1 W2 ∧ x0 ∈ W1 ∧
      IsOpen W ∧ f x0 ∈ W ∧ f ⁻¹' W ⊆ W1 ∪ W2 ∧ ∀ x, f x = f x0 → x ∈ W1 → x ∈ U := by
  have := perfect_t2 hf
  obtain ⟨K, hKF, hx0K, hKU, hKc, hLc⟩ := exists_clopen_in_fiber hf hU hsat hx0
  obtain ⟨W1, W2, hW1, hW2, hKW1, hLW2, hW12⟩ :=
    SeparatedNhds.of_isCompact_isCompact hKc hLc Set.disjoint_sdiff_right
  have hFcov : ∀ x, f x = f x0 → x ∈ W1 ∪ W2 := by
    intro x hx
    by_cases hxK : x ∈ K
    · exact Or.inl (hKW1 hxK)
    · exact Or.inr (hLW2 ⟨show x ∈ f ⁻¹' {f x0} from hx, hxK⟩)
  have hNc : IsClosed (W1 ∪ W2)ᶜ := (hW1.union hW2).isClosed_compl
  have hfc : IsClosed (f '' (W1 ∪ W2)ᶜ) := perfect_closed hf _ hNc
  refine ⟨W1, W2, (f '' (W1 ∪ W2)ᶜ)ᶜ, hW1, hW2, hW12, hKW1 hx0K, hfc.isOpen_compl, ?_, ?_, ?_⟩
  · rintro ⟨x, hx, hfx⟩
    exact hx (hFcov x hfx)
  · intro x hx
    by_contra hn
    exact hx ⟨x, hn, rfl⟩
  · intro x hx hxW1
    by_cases hxK : x ∈ K
    · exact hKU hxK
    · exact absurd (hLW2 ⟨show x ∈ f ⁻¹' {f x0} from hx, hxK⟩) (Set.disjoint_left.1 hW12 hxW1)

/-- Clopen neighbourhoods in the fibre over `y` of points of the fibre-component space. -/
private lemma fiber_nbhd {f : X → Y} (hf : IsPerfectMapping f) {x0 : X}
    {O : Set (FiberComponentSpace f)} (hO : IsOpen O) (hx0O : qmk f x0 ∈ O) {y : Y} (hy : f x0 = y) :
    ∃ P Q : Set (FiberComponentSpace f), IsOpen P ∧ IsOpen Q ∧ qmk f x0 ∈ P ∧
      (∀ w ∈ qlift f ⁻¹' {y}, w ∈ P → w ∈ O) ∧ (∀ w ∈ qlift f ⁻¹' {y}, (w ∈ P ↔ w ∉ Q)) := by
  subst hy
  have hU : IsOpen (qmk f ⁻¹' O) := hO.preimage (continuous_qmk f)
  have hsatU : ∀ x ∈ qmk f ⁻¹' O, ∀ x', fiberComponentRel f x x' → x' ∈ qmk f ⁻¹' O := by
    intro x hx x' hr
    have hq : qmk f x = qmk f x' := Quotient.sound (s := fiberComponentSetoid f) (a := x) (b := x') hr
    show qmk f x' ∈ O
    rw [← hq]
    exact hx
  obtain ⟨W1, W2, W, hW1, hW2, hW12, hx0W1, hW, hfW, hsubW, hlast⟩ :=
    exists_separation hf hU hsatU hx0O
  have hcont : Continuous f := perfect_cont hf
  have hV1 : IsOpen (W1 ∩ f ⁻¹' W) := hW1.inter (hW.preimage hcont)
  have hV2 : IsOpen (W2 ∩ f ⁻¹' W) := hW2.inter (hW.preimage hcont)
  have hsub' : f ⁻¹' W ⊆ W2 ∪ W1 := by
    rw [Set.union_comm]
    exact hsubW
  have hsat1 : ∀ v ∈ W1 ∩ f ⁻¹' W, ∀ x', fiberComponentRel f v x' → x' ∈ W1 ∩ f ⁻¹' W := by
    rintro v ⟨hvW1, hvW⟩ x' hr
    have hfx : f x' = f v := fiberComponentRel_fiber f hr
    refine ⟨sat_of_clopen hW1 hW2 hW12 hsubW hvW1 hvW x' hr, ?_⟩
    show f x' ∈ W
    rw [hfx]
    exact hvW
  have hsat2 : ∀ v ∈ W2 ∩ f ⁻¹' W, ∀ x', fiberComponentRel f v x' → x' ∈ W2 ∩ f ⁻¹' W := by
    rintro v ⟨hvW2, hvW⟩ x' hr
    have hfx : f x' = f v := fiberComponentRel_fiber f hr
    refine ⟨sat_of_clopen hW2 hW1 hW12.symm hsub' hvW2 hvW x' hr, ?_⟩
    show f x' ∈ W
    rw [hfx]
    exact hvW
  have hmemP : ∀ x', qmk f x' ∈ qmk f '' (W1 ∩ f ⁻¹' W) ↔ x' ∈ W1 ∩ f ⁻¹' W :=
    fun x' => Set.ext_iff.1 (preimage_image_qmk hsat1) x'
  have hmemQ : ∀ x', qmk f x' ∈ qmk f '' (W2 ∩ f ⁻¹' W) ↔ x' ∈ W2 ∩ f ⁻¹' W :=
    fun x' => Set.ext_iff.1 (preimage_image_qmk hsat2) x'
  have hmemP' : ∀ x', f x' = f x0 → (qmk f x' ∈ qmk f '' (W1 ∩ f ⁻¹' W) ↔ x' ∈ W1) := by
    intro x' hx'
    rw [hmemP x']
    constructor
    · intro h
      exact h.1
    · intro h
      exact ⟨h, by show f x' ∈ W; rw [hx']; exact hfW⟩
  have hmemQ' : ∀ x', f x' = f x0 → (qmk f x' ∈ qmk f '' (W2 ∩ f ⁻¹' W) ↔ x' ∈ W2) := by
    intro x' hx'
    rw [hmemQ x']
    constructor
    · intro h
      exact h.1
    · intro h
      exact ⟨h, by show f x' ∈ W; rw [hx']; exact hfW⟩
  refine ⟨qmk f '' (W1 ∩ f ⁻¹' W), qmk f '' (W2 ∩ f ⁻¹' W), ?_, ?_, ?_, ?_, ?_⟩
  · have hP1 : IsOpen (qmk f ⁻¹' (qmk f '' (W1 ∩ f ⁻¹' W))) := by
      rw [preimage_image_qmk hsat1]
      exact hV1
    exact isOpen_coinduced.2 hP1
  · have hP2 : IsOpen (qmk f ⁻¹' (qmk f '' (W2 ∩ f ⁻¹' W))) := by
      rw [preimage_image_qmk hsat2]
      exact hV2
    exact isOpen_coinduced.2 hP2
  · exact ⟨x0, ⟨hx0W1, hfW⟩, rfl⟩
  · rintro w hw hwP
    obtain ⟨x', rfl⟩ := Quotient.exists_rep w
    have hfx' : f x' = f x0 := hw
    exact hlast x' hfx' ((hmemP' x' hfx').1 hwP)
  · rintro w hw
    obtain ⟨x', rfl⟩ := Quotient.exists_rep w
    have hfx' : f x' = f x0 := hw
    have hx'W : x' ∈ f ⁻¹' W := by
      show f x' ∈ W
      rw [hfx']
      exact hfW
    rw [hmemP' x' hfx', hmemQ' x' hfx']
    constructor
    · intro h1 h2
      exact Set.disjoint_left.1 hW12 h1 h2
    · intro h2
      rcases hsubW hx'W with h1 | h1
      · exact h1
      · exact absurd h1 h2

/-- The fibre-component space is a `T₁`-space. -/
private lemma t1_fiberComponentSpace {f : X → Y} (hf : IsPerfectMapping f) :
    T1Space (FiberComponentSpace f) := by
  refine ⟨fun z => ?_⟩
  refine Quotient.inductionOn z (fun x => ?_)
  have h : IsClosed (qmk f ⁻¹' {qmk f x}) := by
    rw [qmk_preimage]
    exact isClosed_fiberComponentIn hf x
  exact isClosed_coinduced.2 h

/-- Each non-empty fibre of `qlift f` is zero-dimensional. -/
private lemma zeroDim_of_nonempty {f : X → Y} (hf : IsPerfectMapping f) (y : Y)
    (hne : (qlift f ⁻¹' {y}).Nonempty) : IsZeroDimensional ↥(qlift f ⁻¹' {y}) := by
  have := t1_fiberComponentSpace hf
  have hzd : ZeroDimensionalSpace ↥(qlift f ⁻¹' {y}) := by
    refine ZeroDimensionalSpace.of_isTopologicalBasis
      (u := {A : Set ↥(qlift f ⁻¹' {y}) | IsClopen A}) (fun A hA => hA) ?_
    refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun A hA => hA.isOpen) ?_
    intro a A ha hA
    obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hA
    obtain ⟨x0, hx0⟩ : ∃ x0, qmk f x0 = a.1 := Quotient.exists_rep a.1
    have hmk : qmk f x0 ∈ O := by
      rw [hx0]
      exact ha
    have hy : f x0 = y := by
      have h2 := a.2
      rw [← hx0] at h2
      exact h2
    obtain ⟨P, Q, hP, hQ, hPz, hPO, hPQ⟩ := fiber_nbhd hf hO hmk hy
    have hcompl : (Subtype.val ⁻¹' P : Set ↥(qlift f ⁻¹' {y}))ᶜ = Subtype.val ⁻¹' Q := by
      ext b
      have h := hPQ b.1 b.2
      simp only [Set.mem_compl_iff, Set.mem_preimage]
      tauto
    have hclosed : IsClosed (Subtype.val ⁻¹' P : Set ↥(qlift f ⁻¹' {y})) := by
      apply isOpen_compl_iff.1
      rw [hcompl]
      exact hQ.preimage continuous_subtype_val
    have hclopen : IsClopen (Subtype.val ⁻¹' P : Set ↥(qlift f ⁻¹' {y})) :=
      ⟨hclosed, hP.preimage continuous_subtype_val⟩
    refine ⟨Subtype.val ⁻¹' P, hclopen, ?_, fun b hb => hPO b.1 b.2 hb⟩
    show a.1 ∈ P
    rw [← hx0]
    exact hPz
  exact isZeroDimensional_iff.2 ⟨hne.to_subtype, inferInstance, hzd⟩

end Aux

section Light

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- Engelking 6.2.D.light-monotone-remark. A monotone light mapping has subsingleton fibres: each fibre is
connected (by monotonicity) and hereditarily disconnected (by lightness), so it has at most one point. This is
the formal content of the book's "exact opposite" remark about fibres. -/
theorem subsingleton_fiber_of_isMonotoneMapping_of_isLightMapping
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hm : IsMonotoneMapping f) (hl : IsLightMapping f) (y : Y) :
    (f ⁻¹' {y}).Subsingleton := by
  have : PreconnectedSpace ↥(f ⁻¹' {y}) :=
    isPreconnected_iff_preconnectedSpace.1 ((hm : Continuous f ∧ ∀ y : Y, IsPreconnected (f ⁻¹' {y})).2 y)
  have : TotallyDisconnectedSpace ↥(f ⁻¹' {y}) :=
    (hl : Continuous f ∧ ∀ y : Y, TotallyDisconnectedSpace ↥(f ⁻¹' {y})).2 y
  have := subsingleton_of_preconnected_totallyDisconnected (α := ↥(f ⁻¹' {y}))
  intro a ha b hb
  exact congrArg Subtype.val (Subsingleton.elim (⟨a, ha⟩ : ↥(f ⁻¹' {y})) ⟨b, hb⟩)

/-- Engelking 6.2.D.light-monotone-remark. A monotone zero-dimensional mapping has subsingleton fibres: each
fibre is connected (by monotonicity) and is either empty or zero-dimensional, and a connected zero-dimensional
`T₁`-space has at most one point. This is the formal content of the book's "exact opposite" remark about
fibres. -/
theorem subsingleton_fiber_of_isMonotoneMapping_of_isZeroDimensionalMapping
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hm : IsMonotoneMapping f) (hz : IsZeroDimensionalMapping f) (y : Y) :
    (f ⁻¹' {y}).Subsingleton := by
  rcases (hz : Continuous f ∧ ∀ y : Y, f ⁻¹' {y} = ∅ ∨ IsZeroDimensional ↥(f ⁻¹' {y})).2 y with hempty | hzd
  · rw [hempty]
    exact Set.subsingleton_empty
  · obtain ⟨-, ht1, hzd'⟩ := isZeroDimensional_iff.1 hzd
    have := ht1
    have : ZeroDimensionalSpace ↥(f ⁻¹' {y}) := hzd'
    have : PreconnectedSpace ↥(f ⁻¹' {y}) :=
      isPreconnected_iff_preconnectedSpace.1 ((hm : Continuous f ∧ ∀ y : Y, IsPreconnected (f ⁻¹' {y})).2 y)
    intro a ha b hb
    by_contra hab
    let p : ↥(f ⁻¹' {y}) := ⟨a, ha⟩
    let q : ↥(f ⁻¹' {y}) := ⟨b, hb⟩
    have hpq : p ≠ q := fun h => hab (congrArg Subtype.val h)
    have hp : p ∈ ({q}ᶜ : Set ↥(f ⁻¹' {y})) := fun h => hpq (Set.mem_singleton_iff.1 h)
    obtain ⟨s, ⟨hs, hps⟩, hsub⟩ := (nhds_basis_isClopen p).mem_iff.1 (isOpen_compl_singleton.mem_nhds hp)
    rcases isClopen_iff.1 hs with h0 | h1
    · rw [h0] at hps
      exact hps
    · have hqs : q ∈ s := by
        rw [h1]
        exact Set.mem_univ q
      exact hsub hqs (Set.mem_singleton q)

/-- Engelking 6.2.D.light-monotone-remark. Every perfect mapping `f : X → Y` can be written as a composition
`f = h ∘ g` of a monotone mapping `g : X → Z` and a zero-dimensional mapping `h : Z → Y`, for some space `Z`.
The book proves this in Theorem 6.2.22, which is not restated here. -/
theorem exists_factorization_monotone_zeroDimensional
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : IsPerfectMapping f) :
    ∃ (Z : Type u) (_ : TopologicalSpace Z) (g : X → Z) (h : Z → Y),
      f = h ∘ g ∧ IsMonotoneMapping g ∧ IsZeroDimensionalMapping h := by
  refine ⟨FiberComponentSpace f, inferInstance, qmk f, qlift f, rfl, isMonotone_qmk f, ?_⟩
  unfold IsZeroDimensionalMapping
  refine ⟨continuous_qlift hf, fun y => ?_⟩
  by_cases hne : (qlift f ⁻¹' {y}).Nonempty
  · exact Or.inr (zeroDim_of_nonempty hf y hne)
  · exact Or.inl (Set.not_nonempty_iff_eq_empty.1 hne)

end Light

end Engelking
