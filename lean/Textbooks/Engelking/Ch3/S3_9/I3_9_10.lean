import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_7.I3_7_16
open Set Topology
namespace Engelking

universe u

/-! Strategy. Given compactifications `K0` of `X` and `K` of `Y`, the closure `W` of the graph of
`f` in `K0.Y × K.Y` is a compactification of `X` mapping onto both `K0.Y` and `K.Y`. Perfectness of
`f` shows that the points of `W` lying over `K.c(Y)` are exactly the graph points, and the same holds
over `K0.c(X)` for the first coordinate. Hence the remainders correspond under the two projections,
and an `F_σ` decomposition transfers through compact images. -/

/-- The graph map `x ↦ (c₀ x, c (f x))` into the product of the two compactifications. -/
private abbrev graphMap {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (K0 : Compactification X) (K : Compactification Y) (f : X → Y) : X → K0.Y × K.Y :=
  fun x => (K0.c x, K.c (f x))

/-- The closure of the graph of `f` in the product of the two compactifications. -/
private abbrev graphClosure {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (K0 : Compactification X) (K : Compactification Y) (f : X → Y) : Set (K0.Y × K.Y) :=
  closure (Set.range (graphMap K0 K f))

/-- A point of the graph closure lying over a point `c₀ x` of `c₀(X)` is the graph point at `x`. -/
private lemma graph_eq_of_fst_eq {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (K0 : Compactification X) (K : Compactification Y) {f : X → Y} (hfc : Continuous f)
    {w : K0.Y × K.Y} (hw : w ∈ graphClosure K0 K f) {x : X} (hx : w.1 = K0.c x) :
    w = graphMap K0 K f x := by
  have key : w.2 = K.c (f x) := by
    by_contra hne
    obtain ⟨u, v, hu, hv, hwu, hfv, hd⟩ := t2_separation hne
    have hG : IsOpen (f ⁻¹' (K.c ⁻¹' v)) := (hv.preimage K.isEmbedding.continuous).preimage hfc
    obtain ⟨O0, hO0, hpre⟩ := (K0.isEmbedding.isInducing.isOpen_iff).1 hG
    have hxG : x ∈ f ⁻¹' (K.c ⁻¹' v) := hfv
    rw [← hpre] at hxG
    have hwO0 : w.1 ∈ O0 := by
      rw [hx]
      exact hxG
    obtain ⟨p, ⟨hp1, hp2⟩, x', rfl⟩ :=
      mem_closure_iff.1 hw (O0 ×ˢ u) (hO0.prod hu) ⟨hwO0, hwu⟩
    have hx'G : x' ∈ f ⁻¹' (K.c ⁻¹' v) := by
      rw [← hpre]
      exact hp1
    exact Set.disjoint_left.1 hd hp2 hx'G
  exact Prod.ext hx key

/-- A point of the graph closure lying over a point of `K.c(Y)` is a graph point. -/
private lemma graph_eq_of_snd_eq {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (K0 : Compactification X) (K : Compactification Y) {f : X → Y} (hf : IsPerfectMapping f)
    {w : K0.Y × K.Y} (hw : w ∈ graphClosure K0 K f) {y : Y} (hy : w.2 = K.c y) :
    ∃ x : X, w = graphMap K0 K f x := by
  by_cases ha : w.1 ∈ Set.range K0.c
  · obtain ⟨x, hx⟩ := ha
    exact ⟨x, graph_eq_of_fst_eq K0 K hf.continuous hw hx.symm⟩
  · exfalso
    have hpC : w.1 ∉ K0.c '' (f ⁻¹' {y}) := by
      rintro ⟨x, -, hx⟩
      exact ha ⟨x, hx⟩
    have hC : IsCompact (K0.c '' (f ⁻¹' {y})) :=
      (hf.2.2 y).image K0.isEmbedding.continuous
    obtain ⟨V, U, hV, hU, hCV, hwU, hd⟩ := hC.separation_of_notMem hpC
    have hA : IsClosed ((K0.c ⁻¹' V)ᶜ) := (hV.preimage K0.isEmbedding.continuous).isClosed_compl
    have hfA : IsClosed (f '' (K0.c ⁻¹' V)ᶜ) := hf.2.1.2 _ hA
    have hyO : K.c y ∉ closure (K.c '' (f '' (K0.c ⁻¹' V)ᶜ)) := by
      intro hmem
      have hy' : y ∈ closure (f '' (K0.c ⁻¹' V)ᶜ) := by
        rw [K.isEmbedding.closure_eq_preimage_closure_image]
        exact hmem
      rw [hfA.closure_eq] at hy'
      obtain ⟨x, hxA, hxy⟩ := hy'
      have hxV : K0.c x ∈ V := hCV ⟨x, hxy, rfl⟩
      exact hxA hxV
    have hO : IsOpen (closure (K.c '' (f '' (K0.c ⁻¹' V)ᶜ)))ᶜ :=
      isClosed_closure.isOpen_compl
    obtain ⟨p, ⟨hp1, hp2⟩, x', rfl⟩ :=
      mem_closure_iff.1 hw (U ×ˢ (closure (K.c '' (f '' (K0.c ⁻¹' V)ᶜ)))ᶜ) (hU.prod hO)
        ⟨hwU, by rw [hy]; exact hyO⟩
    have hx'V : K0.c x' ∉ V := Set.disjoint_right.1 hd hp1
    have hmem : K.c (f x') ∈ closure (K.c '' (f '' (K0.c ⁻¹' V)ᶜ)) :=
      subset_closure ⟨f x', ⟨x', hx'V, rfl⟩, rfl⟩
    exact hp2 hmem

/-- The first projection of the graph closure is onto `K0.Y`. -/
private lemma fst_image_graphClosure {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (K0 : Compactification X) (K : Compactification Y) (f : X → Y) :
    Prod.fst '' graphClosure K0 K f = Set.univ := by
  have hc : IsClosed (Prod.fst '' graphClosure K0 K f) :=
    (isClosed_closure.isCompact.image continuous_fst).isClosed
  have hsub : closure (Set.range K0.c) ⊆ Prod.fst '' graphClosure K0 K f := by
    apply closure_minimal _ hc
    rintro _ ⟨x, rfl⟩
    exact ⟨graphMap K0 K f x, subset_closure ⟨x, rfl⟩, rfl⟩
  rw [K0.dense.closure_range] at hsub
  exact Set.univ_subset_iff.1 hsub

/-- The second projection of the graph closure is onto `K.Y` (uses surjectivity of `f`). -/
private lemma snd_image_graphClosure {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (K0 : Compactification X) (K : Compactification Y) {f : X → Y} (hsurj : Function.Surjective f) :
    Prod.snd '' graphClosure K0 K f = Set.univ := by
  have hc : IsClosed (Prod.snd '' graphClosure K0 K f) :=
    (isClosed_closure.isCompact.image continuous_snd).isClosed
  have hsub : closure (Set.range K.c) ⊆ Prod.snd '' graphClosure K0 K f := by
    apply closure_minimal _ hc
    rintro _ ⟨y, rfl⟩
    obtain ⟨x, rfl⟩ := hsurj y
    exact ⟨graphMap K0 K f x, subset_closure ⟨x, rfl⟩, rfl⟩
  rw [K.dense.closure_range] at hsub
  exact Set.univ_subset_iff.1 hsub

/-- Transfer of `F_σ`-remainders from `X` to `Y`. -/
private lemma isFsigma_remainder_of_fst {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (K0 : Compactification X) (K : Compactification Y) {f : X → Y} (hf : IsPerfectMapping f)
    (hsurj : Function.Surjective f) (hF : IsFsigma K0.remainder) : IsFsigma K.remainder := by
  obtain ⟨F, hFc, hFeq⟩ := hF
  have hrem : K.remainder = Prod.snd '' (graphClosure K0 K f ∩ Prod.fst ⁻¹' K0.remainder) := by
    ext b
    constructor
    · intro hb
      have hb' : b ∈ Prod.snd '' graphClosure K0 K f := by
        rw [snd_image_graphClosure K0 K hsurj]
        exact Set.mem_univ b
      obtain ⟨w, hwW, hwb⟩ := hb'
      refine ⟨w, ⟨hwW, ?_⟩, hwb⟩
      show w.1 ∉ Set.range K0.c
      rintro ⟨x, hx⟩
      have hw : w = graphMap K0 K f x := graph_eq_of_fst_eq K0 K hf.continuous hwW hx.symm
      have hw2 : w.2 = K.c (f x) := congrArg Prod.snd hw
      have hb' : b ∉ Set.range K.c := hb
      exact hb' ⟨f x, hw2.symm.trans hwb⟩
    · intro hb2
      obtain ⟨w, ⟨hwW, hw1⟩, hwb⟩ := hb2
      subst hwb
      show w.2 ∉ Set.range K.c
      rintro ⟨y, hy⟩
      obtain ⟨x, hx⟩ := graph_eq_of_snd_eq K0 K hf hwW hy.symm
      have hw1' : w.1 ∉ Set.range K0.c := hw1
      exact hw1' ⟨x, (congrArg Prod.fst hx).symm⟩
  refine ⟨fun n => Prod.snd '' (graphClosure K0 K f ∩ Prod.fst ⁻¹' F n), fun n => ?_, ?_⟩
  · have hcl : IsClosed (graphClosure K0 K f ∩ Prod.fst ⁻¹' F n) :=
      isClosed_closure.inter ((hFc n).preimage continuous_fst)
    exact (hcl.isCompact.image continuous_snd).isClosed
  · rw [hrem, hFeq]
    simp only [Set.preimage_iUnion, Set.inter_iUnion, Set.image_iUnion]

/-- Transfer of `F_σ`-remainders from `Y` to `X`. -/
private lemma isFsigma_remainder_of_snd {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (K0 : Compactification X) (K : Compactification Y) {f : X → Y} (hf : IsPerfectMapping f)
    (hG : IsFsigma K.remainder) : IsFsigma K0.remainder := by
  obtain ⟨G, hGc, hGeq⟩ := hG
  have hrem : K0.remainder = Prod.fst '' (graphClosure K0 K f ∩ Prod.snd ⁻¹' K.remainder) := by
    ext a
    constructor
    · intro ha
      have ha' : a ∈ Prod.fst '' graphClosure K0 K f := by
        rw [fst_image_graphClosure K0 K f]
        exact Set.mem_univ a
      obtain ⟨w, hwW, hwa⟩ := ha'
      refine ⟨w, ⟨hwW, ?_⟩, hwa⟩
      show w.2 ∉ Set.range K.c
      rintro ⟨y, hy⟩
      obtain ⟨x, hx⟩ := graph_eq_of_snd_eq K0 K hf hwW hy.symm
      have ha'' : a ∉ Set.range K0.c := ha
      exact ha'' ⟨x, (congrArg Prod.fst hx).symm.trans hwa⟩
    · intro ha2
      obtain ⟨w, ⟨hwW, hw2⟩, hwa⟩ := ha2
      subst hwa
      show w.1 ∉ Set.range K0.c
      rintro ⟨x, hx⟩
      have hw : w = graphMap K0 K f x := graph_eq_of_fst_eq K0 K hf.continuous hwW hx.symm
      have hw2' : w.2 = K.c (f x) := congrArg Prod.snd hw
      have hw2'' : w.2 ∉ Set.range K.c := hw2
      exact hw2'' ⟨f x, hw2'.symm⟩
  refine ⟨fun n => Prod.fst '' (graphClosure K0 K f ∩ Prod.snd ⁻¹' G n), fun n => ?_, ?_⟩
  · have hcl : IsClosed (graphClosure K0 K f ∩ Prod.snd ⁻¹' G n) :=
      isClosed_closure.inter ((hGc n).preimage continuous_snd)
    exact (hcl.isCompact.image continuous_fst).isClosed
  · rw [hrem, hGeq]
    simp only [Set.preimage_iUnion, Set.inter_iUnion, Set.image_iUnion]

/-- Engelking 3.9.10. If `X` and `Y` are Tychonoff spaces and a perfect mapping `f` maps `X` onto `Y`,
then `X` is Čech-complete if and only if `Y` is Čech-complete. -/
theorem isCechComplete_iff_of_isPerfectMapping_surjective {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsTychonoff X) (hY : IsTychonoff Y)
    (f : X → Y) (hf : IsPerfectMapping f) (hsurj : Function.Surjective f) :
    IsCechComplete X ↔ IsCechComplete Y := by
  constructor
  · intro h
    unfold IsCechComplete at h ⊢
    exact ⟨hY, fun K => isFsigma_remainder_of_fst (betaCompactification X hX) K hf hsurj
      (h.2 (betaCompactification X hX))⟩
  · intro h
    unfold IsCechComplete at h ⊢
    exact ⟨hX, fun K0 => isFsigma_remainder_of_snd K0 (betaCompactification Y hY) hf
      (h.2 (betaCompactification Y hY))⟩

end Engelking
