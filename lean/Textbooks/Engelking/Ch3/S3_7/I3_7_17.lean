import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_7.I3_7_16
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.17. For a continuous map `f` between Tychonoff spaces, `f` is perfect exactly when
it admits no continuous extension over any Hausdorff space `Z` in which the domain sits as a dense
proper subspace (via an embedding `e`). -/
theorem isPerfectMapping_iff_forall_not_extendable_over_hausdorff
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsTychonoff X) (hY : IsTychonoff Y) (f : X → Y) (hf : Continuous f) :
    IsPerfectMapping f ↔
      ∀ (Z : Type u) [TopologicalSpace Z] (e : X → Z),
        T2Space Z → IsEmbedding e → DenseRange e → range e ≠ univ →
          ¬ ∃ F : Z → Y, Continuous F ∧ ∀ x : X, F (e x) = f x := by
  constructor
  · -- A perfect map cannot be extended: the fibre over the value of the extension is compact,
    -- so it can be separated from the remaining point, and closedness of `f` makes the
    -- extension pull the separation back to a contradiction with density.
    rintro hperf Z hZt e hT2 he hdense hne ⟨F', hF', hext⟩
    obtain ⟨z, hz⟩ : ∃ z, z ∉ range e := by
      by_contra hc
      apply hne
      apply Set.eq_univ_of_forall
      intro z
      by_contra hz
      exact hc ⟨z, hz⟩
    have hK : IsCompact (f ⁻¹' {F' z}) := hperf.2.2 (F' z)
    have hC : IsCompact (e '' (f ⁻¹' {F' z})) := hK.image he.continuous
    have hzC : z ∉ e '' (f ⁻¹' {F' z}) := by
      rintro ⟨x, -, rfl⟩
      exact hz ⟨x, rfl⟩
    obtain ⟨W, V, hW, hV, hCW, hzV, hWV⟩ := hC.separation_of_notMem hzC
    have hA : IsClosed ((e ⁻¹' W)ᶜ) := (hW.preimage he.continuous).isClosed_compl
    have hfA : IsClosed (f '' (e ⁻¹' W)ᶜ) := hperf.2.1.2 _ hA
    have hzN : F' z ∈ (f '' (e ⁻¹' W)ᶜ)ᶜ := by
      rintro ⟨a, ha, hay⟩
      apply ha
      exact hCW ⟨a, hay, rfl⟩
    have hG : IsOpen (F' ⁻¹' (f '' (e ⁻¹' W)ᶜ)ᶜ) := hfA.isOpen_compl.preimage hF'
    obtain ⟨x, hxV, hxG⟩ := hdense.exists_mem_open (hV.inter hG) ⟨z, hzV, hzN⟩
    have hxW : e x ∈ W := by
      by_contra hn
      apply hxG
      rw [hext x]
      exact ⟨x, hn, rfl⟩
    exact Set.disjoint_left.1 hWV hxW hxV
  · -- Converse: if `f` is not perfect, the Stone–Čech extension `βX → βY` of `f` sends some point
    -- of `βX \ X` into `Y`; the preimage of `Y` is then a dense proper Hausdorff extension of `X`.
    intro h
    by_contra hnp
    have hT := isPerfectMapping_tfae_betaCompactification hX hY f hf
    have hg : Continuous ((betaCompactification Y hY).c ∘ f) :=
      (betaCompactification Y hY).isEmbedding.continuous.comp hf
    have hF0 : ∃ F₀ : (betaCompactification X hX).Y → (betaCompactification Y hY).Y,
        Continuous F₀ ∧ ∀ x : X, F₀ ((betaCompactification X hX).c x) = (betaCompactification Y hY).c (f x) :=
      ⟨stoneCechExtend hg, continuous_stoneCechExtend hg, fun x => stoneCechExtend_stoneCechUnit hg x⟩
    obtain ⟨F₀, hF₀, hext₀⟩ := hF0
    have hiii : (∃ F : (betaCompactification X hX).Y → (betaCompactification Y hY).Y,
        Continuous F ∧ (∀ x : X, F ((betaCompactification X hX).c x) =
          (betaCompactification Y hY).c (f x)) ∧
        ∀ p ∈ (betaCompactification X hX).remainder, F p ∈ (betaCompactification Y hY).remainder) →
        IsPerfectMapping f := (hT.out 1 3).2
    have hrem : ¬ ∀ p ∈ (betaCompactification X hX).remainder,
        F₀ p ∈ (betaCompactification Y hY).remainder :=
      fun hall => hnp (hiii ⟨F₀, hF₀, hext₀, hall⟩)
    obtain ⟨p, hp, hpY⟩ : ∃ p ∈ (betaCompactification X hX).remainder,
        F₀ p ∈ Set.range (betaCompactification Y hY).c := by
      by_contra hc
      apply hrem
      intro p hp
      by_contra hn
      exact hc ⟨p, hp, by simpa [Compactification.remainder] using hn⟩
    have : Nonempty Y := by
      obtain ⟨y0, -⟩ := hpY
      exact ⟨y0⟩
    obtain ⟨S, hS⟩ : ∃ S : Set (betaCompactification X hX).Y,
        ∀ z, z ∈ S ↔ F₀ z ∈ Set.range (betaCompactification Y hY).c :=
      ⟨{z | F₀ z ∈ Set.range (betaCompactification Y hY).c}, fun z => Iff.rfl⟩
    have hcS : ∀ x : X, (betaCompactification X hX).c x ∈ S := fun x =>
      (hS _).2 ⟨f x, (hext₀ x).symm⟩
    have hemb : IsEmbedding (Set.codRestrict (betaCompactification X hX).c S hcS) :=
      (betaCompactification X hX).isEmbedding.codRestrict S hcS
    have hdense : DenseRange (Set.codRestrict (betaCompactification X hX).c S hcS) := by
      unfold DenseRange
      intro z
      rw [closure_subtype]
      have himg : (Subtype.val : S → (betaCompactification X hX).Y) ''
          Set.range (Set.codRestrict (betaCompactification X hX).c S hcS) =
            Set.range (betaCompactification X hX).c := by
        rw [← Set.range_comp]
        rfl
      rw [himg, (betaCompactification X hX).dense.closure_range]
      exact Set.mem_univ _
    have hne : Set.range (Set.codRestrict (betaCompactification X hX).c S hcS) ≠ Set.univ := by
      intro huniv
      have hq : (⟨p, (hS p).2 hpY⟩ : S) ∈ Set.range (Set.codRestrict (betaCompactification X hX).c S hcS) := by
        rw [huniv]
        exact Set.mem_univ _
      obtain ⟨x, hx⟩ := hq
      exact hp ⟨x, congrArg Subtype.val hx⟩
    obtain ⟨F', hF'⟩ : ∃ F' : S → Y, ∀ z : S,
        (betaCompactification Y hY).c (F' z) = F₀ z.1 :=
      ⟨fun z => Function.invFun (betaCompactification Y hY).c (F₀ z.1),
        fun z => Function.invFun_eq ((hS z.1).1 z.2)⟩
    have hF'c : Continuous F' := by
      rw [(betaCompactification Y hY).isEmbedding.continuous_iff]
      have hfun : (betaCompactification Y hY).c ∘ F' = F₀ ∘ Subtype.val := funext hF'
      rw [hfun]
      exact hF₀.comp continuous_subtype_val
    have hext' : ∀ x : X, F' (Set.codRestrict (betaCompactification X hX).c S hcS x) = f x := by
      intro x
      apply (betaCompactification Y hY).isEmbedding.injective
      rw [hF']
      exact hext₀ x
    exact h S (Set.codRestrict (betaCompactification X hX).c S hcS) inferInstance hemb hdense hne
      ⟨F', hF'c, hext'⟩

end Engelking
