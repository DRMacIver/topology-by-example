import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_4.I2_4_13
import Engelking.Ch2.S2_4.I2_4_15
import Engelking.Ch3.S3_5.I3_5_8
open Set Topology
namespace Engelking

universe u v

/-- Helper: a point lies in the remainder exactly when it is not in the image of `X`. -/
private theorem mem_remainder_iff {X : Type u} [TopologicalSpace X] (K : Compactification X)
    (y : K.Y) : y ∈ K.remainder ↔ y ∉ Set.range K.c :=
  Iff.rfl

/-- Helper: the remainder is closed once the image of `X` is open. -/
private theorem remainder_isClosed {X : Type u} [TopologicalSpace X] (K : Compactification X)
    (hopen : IsOpen (Set.range K.c)) : IsClosed K.remainder :=
  isClosed_compl_iff.2 hopen

/-- Helper: in a compactification of a locally compact space, the image of `X` is open. -/
private theorem range_isOpen_of_locallyCompact {X : Type u} [TopologicalSpace X]
    (hX : IsLocallyCompactSpace X) (K : Compactification X) : IsOpen (Set.range K.c) := by
  have hT2X : T2Space X := K.isEmbedding.t2Space
  have hlc : LocallyCompactSpace X := isLocallyCompactSpace_iff_locallyCompactSpace.1 hX
  have hdense : Dense (Set.range K.c) := K.dense
  rw [isOpen_iff_forall_mem_open]
  rintro _ ⟨x, rfl⟩
  obtain ⟨K₀, hK₀c, hK₀x⟩ := exists_compact_mem_nhds x
  have hint : interior K₀ ∈ 𝓝 x := isOpen_interior.mem_nhds (mem_interior_iff_mem_nhds.2 hK₀x)
  rw [K.isEmbedding.isInducing.nhds_eq_comap x] at hint
  obtain ⟨t, ht, hts⟩ := Filter.mem_comap.1 hint
  have hWopen : IsOpen (interior t) := isOpen_interior
  have hxW : K.c x ∈ interior t := mem_interior_iff_mem_nhds.2 ht
  refine ⟨interior t, ?_, hWopen, hxW⟩
  intro y hy
  have hyc : y ∈ closure (K.c '' K₀) := by
    rw [mem_closure_iff]
    intro o ho hyo
    obtain ⟨_, ⟨p, rfl⟩, hpo⟩ := hdense.exists_mem_open (ho.inter hWopen) ⟨y, hyo, hy⟩
    have hpt : K.c p ∈ t := interior_subset hpo.2
    have hpK : p ∈ K₀ := interior_subset (hts (show p ∈ K.c ⁻¹' t from hpt))
    exact ⟨K.c p, hpo.1, p, hpK, rfl⟩
  have hclosed : IsClosed (K.c '' K₀) := (hK₀c.image K.isEmbedding.continuous).isClosed
  rw [hclosed.closure_eq] at hyc
  obtain ⟨p, -, rfl⟩ := hyc
  exact ⟨p, rfl⟩

section RemainderQuotient

open Classical

/-- Helper: the map `cX → Y ⊔ cX` that sends a point of the remainder to the left copy of its
`f`-value and every other point to the right copy of itself. Its kernel collapses the fibres of `f`. -/
private noncomputable def remG {X : Type u} [TopologicalSpace X] {Y : Type v}
    (K : Compactification X) (f : K.remainder → Y) (y : K.Y) : Y ⊕ K.Y :=
  if h : y ∈ K.remainder then Sum.inl (f ⟨y, h⟩) else Sum.inr y

private theorem remG_of_mem {X : Type u} [TopologicalSpace X] {Y : Type v}
    (K : Compactification X) (f : K.remainder → Y) {y : K.Y} (h : y ∈ K.remainder) :
    remG K f y = Sum.inl (f ⟨y, h⟩) := by
  simp [remG, h]

private theorem remG_of_not_mem {X : Type u} [TopologicalSpace X] {Y : Type v}
    (K : Compactification X) (f : K.remainder → Y) {y : K.Y} (h : y ∉ K.remainder) :
    remG K f y = Sum.inr y := by
  simp [remG, h]

private theorem remG_eq_iff {X : Type u} [TopologicalSpace X] {Y : Type v}
    (K : Compactification X) (f : K.remainder → Y) (a b : K.Y) :
    remG K f a = remG K f b ↔
      a = b ∨ ∃ (ha : a ∈ K.remainder) (hb : b ∈ K.remainder), f ⟨a, ha⟩ = f ⟨b, hb⟩ := by
  by_cases ha : a ∈ K.remainder <;> by_cases hb : b ∈ K.remainder
  · rw [remG_of_mem K f ha, remG_of_mem K f hb, Sum.inl.injEq]
    constructor
    · intro h
      exact Or.inr ⟨ha, hb, h⟩
    · rintro (h | ⟨_, _, h⟩)
      · subst h
        rfl
      · exact h
  · rw [remG_of_mem K f ha, remG_of_not_mem K f hb]
    constructor
    · intro h
      exact absurd h Sum.inl_ne_inr
    · rintro (h | ⟨_, hb', _⟩)
      · subst h
        exact absurd ha hb
      · exact absurd hb' hb
  · rw [remG_of_not_mem K f ha, remG_of_mem K f hb]
    constructor
    · intro h
      exact absurd h Sum.inr_ne_inl
    · rintro (h | ⟨ha', _, _⟩)
      · subst h
        exact absurd hb ha
      · exact absurd ha' ha
  · rw [remG_of_not_mem K f ha, remG_of_not_mem K f hb, Sum.inr.injEq]
    constructor
    · intro h
      exact Or.inl h
    · rintro (h | ⟨ha', _, _⟩)
      · exact h
      · exact absurd ha' ha

/-- Helper: the equivalence relation whose classes are the fibres of `f` inside the remainder and
the singletons of points of `cX` outside it. -/
private noncomputable def remSetoid {X : Type u} [TopologicalSpace X] {Y : Type v}
    (K : Compactification X) (f : K.remainder → Y) : Setoid K.Y :=
  Setoid.ker (remG K f)

private theorem mk_eq_iff {X : Type u} [TopologicalSpace X] {Y : Type v}
    (K : Compactification X) (f : K.remainder → Y) (a b : K.Y) :
    Quotient.mk (remSetoid K f) a = Quotient.mk (remSetoid K f) b ↔
      remG K f a = remG K f b := by
  rw [Quotient.eq]
  exact Iff.rfl

/-- Helper: points of the remainder with the same `f`-value are identified. -/
private theorem f_eq_of_mk_eq {X : Type u} [TopologicalSpace X] {Y : Type v}
    (K : Compactification X) (f : K.remainder → Y) {a b : K.Y} (ha : a ∈ K.remainder)
    (hb : b ∈ K.remainder) (h : Quotient.mk (remSetoid K f) a = Quotient.mk (remSetoid K f) b) :
    f ⟨a, ha⟩ = f ⟨b, hb⟩ := by
  rcases (remG_eq_iff K f a b).1 ((mk_eq_iff K f a b).1 h) with e | ⟨_, _, e⟩
  · subst e
    rfl
  · exact e

/-- Helper: the graph of the relation is closed. -/
private theorem isClosed_remG_rel {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] [T2Space Y] (K : Compactification X) (f : K.remainder → Y)
    (hf : Continuous f) (hR : IsClosed K.remainder) :
    IsClosed {p : K.Y × K.Y | remG K f p.1 = remG K f p.2} := by
  have hP : IsClosed {p : K.remainder × K.remainder | f p.1 = f p.2} :=
    isClosed_eq (hf.comp continuous_fst) (hf.comp continuous_snd)
  have hemb : IsClosedEmbedding
      (Prod.map (Subtype.val : K.remainder → K.Y) (Subtype.val : K.remainder → K.Y)) :=
    hR.isClosedEmbedding_subtypeVal.prodMap hR.isClosedEmbedding_subtypeVal
  have hT := hemb.isClosedMap _ hP
  have heq : {p : K.Y × K.Y | remG K f p.1 = remG K f p.2} =
      diagonal K.Y ∪ Prod.map (Subtype.val : K.remainder → K.Y) (Subtype.val : K.remainder → K.Y) ''
        {p : K.remainder × K.remainder | f p.1 = f p.2} := by
    ext ⟨a, b⟩
    rw [mem_ofPred_eq, remG_eq_iff]
    constructor
    · rintro (h | ⟨ha, hb, h⟩)
      · exact Set.mem_union_left _ h
      · exact Set.mem_union_right _ ⟨(⟨a, ha⟩, ⟨b, hb⟩), h, rfl⟩
    · rintro (h | ⟨⟨⟨a', ha⟩, ⟨b', hb⟩⟩, h, hab⟩)
      · exact Or.inl h
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj hab
        exact Or.inr ⟨ha, hb, h⟩
  rw [heq]
  exact isClosed_diagonal.union hT

/-- Helper: the quotient map is a closed map. -/
private theorem isClosedMap_remMk {X : Type u} [TopologicalSpace X] {Y : Type v}
    (K : Compactification X) (f : K.remainder → Y)
    (hS : IsClosed {p : K.Y × K.Y | remG K f p.1 = remG K f p.2}) :
    IsClosedMap (Quotient.mk (remSetoid K f)) := by
  intro C hC
  have hq : IsQuotientMap (Quotient.mk (remSetoid K f)) := isQuotientMap_quotient_mk'
  have hpre : Quotient.mk (remSetoid K f) ⁻¹' (Quotient.mk (remSetoid K f) '' C) =
      Prod.snd '' ({p : K.Y × K.Y | remG K f p.1 = remG K f p.2} ∩ (C ×ˢ univ)) := by
    ext y
    constructor
    · rintro ⟨c, hcC, hcy⟩
      exact ⟨(c, y), ⟨(mk_eq_iff K f c y).1 hcy, hcC, mem_univ _⟩, rfl⟩
    · rintro ⟨⟨c, y'⟩, ⟨h, hc, _⟩, rfl⟩
      exact ⟨c, hc, (mk_eq_iff K f c y').2 h⟩
  apply hq.isCoinducing.isClosed_preimage.1
  rw [hpre]
  exact isClosedMap_snd_of_compactSpace _ (hS.inter (hC.prod isClosed_univ))

/-- Helper: the quotient of `cX` by the relation is Hausdorff. -/
private theorem t2Space_remQuot {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] [T2Space Y] (K : Compactification X) (f : K.remainder → Y)
    (hf : Continuous f) (hR : IsClosed K.remainder) :
    T2Space (Quotient (remSetoid K f)) := by
  have hS := isClosed_remG_rel K f hf hR
  have hcl := isClosedMap_remMk K f hS
  have hfib : ∀ z : Quotient (remSetoid K f), IsCompact (Quotient.mk (remSetoid K f) ⁻¹' {z}) := by
    intro z
    obtain ⟨y, rfl⟩ := Quotient.exists_rep z
    have hpre : Quotient.mk (remSetoid K f) ⁻¹' {Quotient.mk (remSetoid K f) y} =
        (fun a => (a, y)) ⁻¹' {p : K.Y × K.Y | remG K f p.1 = remG K f p.2} := by
      ext a
      exact mk_eq_iff K f a y
    rw [hpre]
    exact (hS.preimage (continuous_id.prodMk continuous_const)).isCompact
  have hpro : IsProperMap (Quotient.mk (remSetoid K f)) :=
    isProperMap_iff_isClosedMap_and_compact_fibers.2 ⟨continuous_quotient_mk', hcl, hfib⟩
  rw [t2_iff_isClosed_diagonal]
  have hdiag : Prod.map (Quotient.mk (remSetoid K f)) (Quotient.mk (remSetoid K f)) ''
      {p : K.Y × K.Y | remG K f p.1 = remG K f p.2} =
      diagonal (Quotient (remSetoid K f)) := by
    ext ⟨z1, z2⟩
    constructor
    · rintro ⟨⟨a, b⟩, hab, h⟩
      simp only [Prod.map, Prod.mk.injEq] at h
      obtain ⟨rfl, rfl⟩ := h
      exact (mk_eq_iff K f a b).2 hab
    · intro h
      have h' : z1 = z2 := h
      subst h'
      obtain ⟨a, rfl⟩ := Quotient.exists_rep z1
      exact ⟨(a, a), rfl, rfl⟩
  rw [← hdiag]
  exact (hpro.prodMap hpro).isClosedMap _ hS

/-- Helper: the quotient map restricted to the open saturated part `c(X)` gives an embedding. -/
private theorem remQuot_isEmbedding {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] [T2Space Y] (K : Compactification X) (f : K.remainder → Y)
    (hopen : IsOpen (Set.range K.c)) :
    IsEmbedding (fun x => Quotient.mk (remSetoid K f) (K.c x)) := by
  have hq : IsQuotientMap (Quotient.mk (remSetoid K f)) := isQuotientMap_quotient_mk'
  have hnot : ∀ x, K.c x ∉ K.remainder := fun x h => h ⟨x, rfl⟩
  have hsat : ∀ O : Set K.Y, O ⊆ Set.range K.c →
      Quotient.mk (remSetoid K f) ⁻¹' (Quotient.mk (remSetoid K f) '' O) = O := by
    intro O hO
    ext y
    constructor
    · rintro ⟨o, ho, hoy⟩
      rcases (remG_eq_iff K f o y).1 ((mk_eq_iff K f o y).1 hoy) with e | ⟨ho', _, _⟩
      · rw [← e]
        exact ho
      · exact absurd ho' (fun h => h (hO ho))
    · intro hy
      exact ⟨y, hy, rfl⟩
  have hopenO : ∀ O : Set K.Y, IsOpen O → O ⊆ Set.range K.c →
      IsOpen (Quotient.mk (remSetoid K f) '' O) := by
    intro O hO hOR
    exact hq.isCoinducing.isOpen_preimage.1 (by rw [hsat O hOR]; exact hO)
  have hcont : Continuous (fun x => Quotient.mk (remSetoid K f) (K.c x)) :=
    continuous_quotient_mk'.comp K.isEmbedding.continuous
  have hinj : Function.Injective (fun x => Quotient.mk (remSetoid K f) (K.c x)) := by
    intro x x' h
    have h1 : Quotient.mk (remSetoid K f) (K.c x) = Quotient.mk (remSetoid K f) (K.c x') := h
    have h2 := (mk_eq_iff K f _ _).1 h1
    rw [remG_of_not_mem K f (hnot x), remG_of_not_mem K f (hnot x'), Sum.inr.injEq] at h2
    exact K.isEmbedding.injective h2
  have hopenmap : IsOpenMap (fun x => Quotient.mk (remSetoid K f) (K.c x)) := by
    intro V hV
    obtain ⟨W, hW, hWV⟩ := (K.isEmbedding.isInducing.isOpen_iff).1 hV
    have hcV : K.c '' V = W ∩ Set.range K.c := by
      rw [← hWV, Set.image_preimage_eq_inter_range]
    have hfun : (fun x => Quotient.mk (remSetoid K f) (K.c x)) '' V =
        Quotient.mk (remSetoid K f) '' (K.c '' V) :=
      (Set.image_image _ _ _).symm
    rw [hfun, hcV]
    exact hopenO _ (hW.inter hopen) inter_subset_right
  exact (IsOpenEmbedding.of_continuous_injective_isOpenMap hcont hinj hopenmap).isEmbedding

/-- Helper: the image of a dense set under the quotient map is dense. -/
private theorem remQuot_dense {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] [T2Space Y] (K : Compactification X) (f : K.remainder → Y) :
    DenseRange (fun x => Quotient.mk (remSetoid K f) (K.c x)) :=
  DenseRange.comp
    (Function.Surjective.denseRange (fun z => by
      obtain ⟨a, rfl⟩ := Quotient.exists_rep z
      exact ⟨a, rfl⟩))
    K.dense continuous_quotient_mk'

/-- Helper: the compactification `c'X = q ∘ c` obtained by collapsing the fibres of `f`. -/
private noncomputable def remQuot {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] [T2Space Y] (K : Compactification X) (f : K.remainder → Y)
    (hf : Continuous f) (hopen : IsOpen (Set.range K.c)) : Compactification X :=
  haveI : T2Space (Quotient (remSetoid K f)) :=
    t2Space_remQuot K f hf (remainder_isClosed K hopen)
  { Y := Quotient (remSetoid K f)
    c := fun x => Quotient.mk (remSetoid K f) (K.c x)
    isEmbedding := remQuot_isEmbedding K f hopen
    dense := remQuot_dense K f }

/-- Helper: the remainder of `c'X` is the image of the remainder of `cX`. -/
private theorem remQuot_remainder_eq {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] [T2Space Y] (K : Compactification X) (f : K.remainder → Y)
    (hf : Continuous f) (hopen : IsOpen (Set.range K.c)) :
    (remQuot K f hf hopen).remainder = Quotient.mk (remSetoid K f) '' K.remainder := by
  ext z
  constructor
  · intro hz
    obtain ⟨y, rfl⟩ := Quotient.exists_rep z
    refine ⟨y, ?_, rfl⟩
    rw [mem_remainder_iff]
    intro hy
    have hz' : Quotient.mk (remSetoid K f) y ∈ Set.range (fun x => Quotient.mk (remSetoid K f) (K.c x)) := by
      obtain ⟨x, hx⟩ := hy
      exact ⟨x, by simp only [hx]⟩
    exact hz hz'
  · rintro ⟨y, hy, rfl⟩ ⟨x, hx⟩
    have hx' : Quotient.mk (remSetoid K f) (K.c x) = Quotient.mk (remSetoid K f) y := hx
    rcases (remG_eq_iff K f (K.c x) y).1 ((mk_eq_iff K f _ _).1 hx') with e | ⟨hcx, _, _⟩
    · exact hy ⟨x, e⟩
    · exact absurd hcx (fun h => h ⟨x, rfl⟩)

/-- Helper: the remainder of `c'X` is homeomorphic to `Y`. -/
private noncomputable def remHomeo {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] [T2Space Y] (K : Compactification X) (f : K.remainder → Y)
    (hf : Continuous f) (hsurj : Function.Surjective f) (hopen : IsOpen (Set.range K.c)) :
    ↥(Quotient.mk (remSetoid K f) '' K.remainder) ≃ₜ Y := by
  have hR : IsClosed K.remainder := remainder_isClosed K hopen
  haveI : T2Space (Quotient (remSetoid K f)) := t2Space_remQuot K f hf hR
  haveI : CompactSpace K.remainder := isCompact_iff_compactSpace.1 hR.isCompact
  have hQc : IsCompact (Quotient.mk (remSetoid K f) '' K.remainder) :=
    hR.isCompact.image continuous_quotient_mk'
  haveI : CompactSpace ↥(Quotient.mk (remSetoid K f) '' K.remainder) :=
    isCompact_iff_compactSpace.1 hQc
  -- the map from the remainder onto its image in the quotient
  let ρ : K.remainder → ↥(Quotient.mk (remSetoid K f) '' K.remainder) :=
    fun r => ⟨Quotient.mk (remSetoid K f) r.1, r.1, r.2, rfl⟩
  have hρc : Continuous ρ :=
    Continuous.subtype_mk (continuous_quotient_mk'.comp continuous_subtype_val) _
  have hρs : Function.Surjective ρ := by
    rintro ⟨z, r, hr, rfl⟩
    exact ⟨⟨r, hr⟩, rfl⟩
  have hρq : IsQuotientMap ρ := IsQuotientMap.of_surjective_continuous hρs hρc
  -- the inverse-image-of-choice definition of the inverse of `ρ`
  let Φ : ↥(Quotient.mk (remSetoid K f) '' K.remainder) → Y :=
    fun z => f (Classical.choose (hρs z))
  have hΦ : ∀ r : K.remainder, Φ (ρ r) = f r := by
    intro r
    have hspec := Classical.choose_spec (hρs (ρ r))
    have hmk : Quotient.mk (remSetoid K f) (Classical.choose (hρs (ρ r))).1 =
        Quotient.mk (remSetoid K f) r.1 := congrArg Subtype.val hspec
    exact f_eq_of_mk_eq K f (Classical.choose (hρs (ρ r))).2 r.2 hmk
  have hcomp : Φ ∘ ρ = f := funext hΦ
  have hΦc : Continuous Φ := hρq.continuous_iff.2 (by rw [hcomp]; exact hf)
  have hΦinj : Function.Injective Φ := by
    intro z1 z2 h
    obtain ⟨a, rfl⟩ := hρs z1
    obtain ⟨b, rfl⟩ := hρs z2
    rw [hΦ a, hΦ b] at h
    apply Subtype.ext
    exact (mk_eq_iff K f a.1 b.1).2
      ((remG_eq_iff K f a.1 b.1).2 (Or.inr ⟨a.2, b.2, h⟩))
  have hΦsurj : Function.Surjective Φ := by
    intro y
    obtain ⟨r, rfl⟩ := hsurj y
    exact ⟨ρ r, hΦ r⟩
  exact Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective Φ ⟨hΦinj, hΦsurj⟩) hΦc

end RemainderQuotient

/-- Engelking 3.5.13. Let `X` be a locally compact space, `cX` one of its compactifications, and `Y` a compact
space that is a continuous image of the remainder `cX \ c(X)`. Then `X` has a compactification `c'X ≤ cX`
whose remainder is homeomorphic to `Y`. -/
theorem exists_compactification_le_remainder_homeomorph
    {X : Type u} [TopologicalSpace X] (hX : IsLocallyCompactSpace X)
    (K : Compactification X) {Y : Type v} [TopologicalSpace Y] (hY : IsCompactSpace Y)
    (hImg : ∃ f : K.remainder → Y, Continuous f ∧ Function.Surjective f) :
    ∃ K' : Compactification X, CompactificationLE K' K ∧ Nonempty (K'.remainder ≃ₜ Y) := by
  obtain ⟨hT2Y, -⟩ : T2Space Y ∧ CompactSpace Y := hY
  obtain ⟨f, hf, hsurj⟩ := hImg
  have hopen : IsOpen (Set.range K.c) := range_isOpen_of_locallyCompact hX K
  refine ⟨remQuot K f hf hopen, ⟨Quotient.mk (remSetoid K f), continuous_quotient_mk', fun x => rfl⟩, ?_⟩
  exact ⟨(Homeomorph.setCongr (remQuot_remainder_eq K f hf hopen)).trans
    (remHomeo K f hf hsurj hopen)⟩

end Engelking
