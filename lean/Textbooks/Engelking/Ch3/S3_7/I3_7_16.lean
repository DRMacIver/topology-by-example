import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_7.I3_7_4
import Engelking.Ch3.S3_7.I3_7_6
open Set Topology
namespace Engelking

universe u

/-- Helper for (i) ⇒ (ii): if `f` is perfect and `F` extends `K0.c ∘ f` continuously, then `F`
sends the remainder of `K0` into the remainder of `K`. The argument separates a fibre of `f` from a
remainder point and uses that `f` is a closed map. -/
private theorem remainder_of_isPerfectMapping {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (K0 : Compactification X) (K : Compactification Y) {f : X → Y}
    (hf : IsPerfectMapping f) {F : K0.Y → K.Y} (hF : Continuous F)
    (hFc : ∀ x : X, F (K0.c x) = K.c (f x)) :
    ∀ p ∈ K0.remainder, F p ∈ K.remainder := by
  intro p hp hFp
  obtain ⟨y, hy⟩ := hFp
  -- The fibre over `y` is compact, and its image in `K0.Y` misses `p`.
  have hKc : IsCompact (K0.c '' (f ⁻¹' {y})) := (hf.2.2 y).image K0.isEmbedding.continuous
  have hpK : p ∉ K0.c '' (f ⁻¹' {y}) := by
    rintro ⟨x, -, rfl⟩
    exact hp ⟨x, rfl⟩
  obtain ⟨V, U, hV, hU, hKV, hpU, hd⟩ := hKc.separation_of_notMem hpK
  -- The points `x` with `K0.c x ∉ V` form a closed set, whose image under `f` is closed.
  have hA : IsClosed ((K0.c ⁻¹' V)ᶜ) := (hV.preimage K0.isEmbedding.continuous).isClosed_compl
  have hfA : IsClosed (f '' (K0.c ⁻¹' V)ᶜ) := hf.2.1.2 _ hA
  -- `p` lies in the closure of the image of this closed set.
  have hpd : p ∈ closure (Set.range K0.c) := by
    rw [K0.dense.closure_range]
    exact Set.mem_univ p
  have hpcl : p ∈ closure (K0.c '' (K0.c ⁻¹' V)ᶜ) := by
    rw [mem_closure_iff]
    intro O hO hpO
    obtain ⟨_, ⟨⟨hwO, hwU⟩, x, rfl⟩⟩ := mem_closure_iff.1 hpd (O ∩ U) (hO.inter hU) ⟨hpO, hpU⟩
    exact ⟨K0.c x, hwO, x, fun hxV => Set.disjoint_left.1 hd hxV hwU, rfl⟩
  -- Pushing the closure forward by `F` gives a point of the closure of `K.c '' (f '' A)`.
  have hset : F '' (K0.c '' (K0.c ⁻¹' V)ᶜ) = K.c '' (f '' (K0.c ⁻¹' V)ᶜ) := by
    rw [Set.image_image, Set.image_image]
    exact Set.image_congr fun x _ => hFc x
  have hFcl : F p ∈ closure (F '' (K0.c '' (K0.c ⁻¹' V)ᶜ)) :=
    image_closure_subset_closure_image hF ⟨p, hpcl, rfl⟩
  rw [hset, ← hy] at hFcl
  -- So `y` lies in the closure of `f '' A`, which is closed, hence `y = f a` with `a ∈ A`.
  have hyS : y ∈ closure (f '' (K0.c ⁻¹' V)ᶜ) := by
    rw [K.isEmbedding.closure_eq_preimage_closure_image]
    exact hFcl
  rw [hfA.closure_eq] at hyS
  obtain ⟨a, ha, hay⟩ := hyS
  exact ha (hKV ⟨a, hay, rfl⟩)

/-- Helper for (iv) ⇒ (i): an extension `F` of `K0.c ∘ f` that sends the remainder into the
remainder of `K` forces `f` to be perfect. Fibres are the preimages under `F` of points, and
closedness of `f` comes from compactness of `K0.Y`. -/
private theorem isPerfectMapping_of_remainder {X Y : Type u} [TopologicalSpace X] [T2Space X]
    [TopologicalSpace Y] (K0 : Compactification X) (K : Compactification Y) {f : X → Y}
    (hcont : Continuous f) {F : K0.Y → K.Y} (hF : Continuous F)
    (hFc : ∀ x : X, F (K0.c x) = K.c (f x))
    (hrem : ∀ p ∈ K0.remainder, F p ∈ K.remainder) : IsPerfectMapping f := by
  refine ⟨inferInstance, ⟨hcont, ?_⟩, ?_⟩
  · intro A hA
    refine isClosed_of_closure_subset ?_
    intro y' hy'
    have hy'' : K.c y' ∈ closure (K.c '' (f '' A)) := by
      rw [K.isEmbedding.closure_eq_preimage_closure_image] at hy'
      exact hy'
    have hsub : K.c '' (f '' A) ⊆ F '' closure (K0.c '' A) := by
      rintro _ ⟨_, ⟨a, ha, rfl⟩, rfl⟩
      exact ⟨K0.c a, subset_closure ⟨a, ha, rfl⟩, hFc a⟩
    have hQc : IsClosed (F '' closure (K0.c '' A)) :=
      ((isClosed_closure.isCompact).image hF).isClosed
    obtain ⟨p, hp, hpF⟩ := closure_minimal hsub hQc hy''
    have hpX : p ∈ Set.range K0.c := by
      by_contra hn
      exact hrem p hn ⟨y', hpF.symm⟩
    obtain ⟨x, rfl⟩ := hpX
    have hx : K0.c x ∈ closure (K0.c '' A) := hp
    have hxcl : x ∈ closure A := by
      rw [K0.isEmbedding.closure_eq_preimage_closure_image]
      exact hx
    rw [hA.closure_eq] at hxcl
    have hfx : f x = y' := K.isEmbedding.injective ((hFc x).symm.trans hpF)
    exact ⟨x, hxcl, hfx⟩
  · intro y
    have hpre : K0.c '' (f ⁻¹' {y}) = F ⁻¹' {K.c y} := by
      ext p
      constructor
      · rintro ⟨x, hx, rfl⟩
        show F (K0.c x) = K.c y
        rw [hFc x, show f x = y from hx]
      · intro hp
        have hp' : F p = K.c y := hp
        have hpX : p ∈ Set.range K0.c := by
          by_contra hn
          exact hrem p hn ⟨y, hp'.symm⟩
        obtain ⟨x, rfl⟩ := hpX
        exact ⟨x, K.isEmbedding.injective ((hFc x).symm.trans hp'), rfl⟩
    have hc : IsCompact (K0.c '' (f ⁻¹' {y})) := by
      rw [hpre]
      exact (isClosed_singleton.preimage hF).isCompact
    exact K0.isEmbedding.isCompact_iff.2 hc

/-- Engelking 3.7.16. For a continuous map `f : X → Y` between Tychonoff spaces, the following are
equivalent: (i) `f` is perfect; (ii) for every compactification `αY` of `Y` there is an extension
`F_α : βX → αY` of `f` sending the remainder `βX \ X` into the remainder `αY \ Y`; (iii) the extension
`F : βX → βY` of `f` sends `βX \ X` into `βY \ Y`; (iv) for some compactification `αY` of `Y` the
extension `F_α : βX → αY` sends `βX \ X` into `αY \ Y`. Each extension is stated as an existential
over continuous maps with the extension property, which is the same as the book's "the extension",
since such an extension is unique (`X` is dense in `βX` and the target is Hausdorff). -/
theorem isPerfectMapping_tfae_betaCompactification {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : IsTychonoff X) (hY : IsTychonoff Y) (f : X → Y)
    (hf : Continuous f) :
    [ IsPerfectMapping f,
      ∀ K : Compactification Y,
        ∃ F : (betaCompactification X hX).Y → K.Y, Continuous F ∧
          (∀ x : X, F ((betaCompactification X hX).c x) = K.c (f x)) ∧
          ∀ p ∈ (betaCompactification X hX).remainder, F p ∈ K.remainder,
      ∃ F : (betaCompactification X hX).Y → (betaCompactification Y hY).Y, Continuous F ∧
          (∀ x : X, F ((betaCompactification X hX).c x) = (betaCompactification Y hY).c (f x)) ∧
          ∀ p ∈ (betaCompactification X hX).remainder, F p ∈ (betaCompactification Y hY).remainder,
      ∃ K : Compactification Y,
        ∃ F : (betaCompactification X hX).Y → K.Y, Continuous F ∧
          (∀ x : X, F ((betaCompactification X hX).c x) = K.c (f x)) ∧
          ∀ p ∈ (betaCompactification X hX).remainder, F p ∈ K.remainder ].TFAE := by
  -- (i) ⇒ (ii): the Stone–Čech extension of `K.c ∘ f` works, and perfectness forces the remainder
  -- to go to the remainder.
  tfae_have 1 → 2 := by
    intro hpm K
    have hg : Continuous (K.c ∘ f) := K.isEmbedding.continuous.comp hf
    have hFc : ∀ x : X, stoneCechExtend hg (stoneCechUnit x) = K.c (f x) :=
      fun x => stoneCechExtend_stoneCechUnit hg x
    exact ⟨stoneCechExtend hg, continuous_stoneCechExtend hg, hFc,
      remainder_of_isPerfectMapping (betaCompactification X hX) K hpm
        (continuous_stoneCechExtend hg) hFc⟩
  -- (ii) ⇒ (iii) and (iii) ⇒ (iv) are specialisations.
  tfae_have 2 → 3 := fun h => h (betaCompactification Y hY)
  tfae_have 3 → 4 := fun h => ⟨betaCompactification Y hY, h⟩
  -- (iv) ⇒ (i): the extension identifies the fibres and makes `f` closed.
  tfae_have 4 → 1 := by
    rintro ⟨K, F, hF, hFc, hrem⟩
    have := isTychonoff_iff_t35Space.1 hX
    exact isPerfectMapping_of_remainder (betaCompactification X hX) K hf hF hFc hrem
  tfae_finish

end Engelking
