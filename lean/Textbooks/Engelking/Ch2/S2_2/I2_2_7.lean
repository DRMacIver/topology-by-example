import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_2.I2_2_1

open Set Topology

namespace Engelking

universe u

/-- Auxiliary: a set in a sum given summandwise by open sets `W s ⊆ X s` is open. -/
theorem sigma_isOpen_fiber {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {W : ∀ s, Set (X s)} (hW : ∀ s, IsOpen (W s)) :
    IsOpen {p : Σ s, X s | p.2 ∈ W p.1} := by
  rw [isOpen_sigma_iff]
  exact fun s => hW s

/-- Auxiliary: a `T₁`-space is obtained from `T₁`-summands (Engelking 2.2.1 gives the closed sets). -/
theorem t1Space_of_hereditarilyNormal {Y : Type u} [TopologicalSpace Y]
    (h : IsHereditarilyNormal Y) : T1Space Y := by
  have h1 : T1Space (Set.univ : Set Y) :=
    (isNormalSpace_iff.1 (isHereditarilyNormal_iff.1 h Set.univ)).1
  exact Topology.IsEmbedding.t1Space (Homeomorph.Set.univ Y).symm.isEmbedding

/-- Engelking 2.2.7. A sum of `T₀`-spaces is a `T₀`-space. -/
theorem t0Space_sigma {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, T0Space (X s)) : T0Space (Σ s, X s) := by
  rw [t0Space_iff_inseparable]
  rintro ⟨s, a⟩ ⟨t, b⟩ hpq
  rw [inseparable_iff_forall_isOpen] at hpq
  by_cases hst : s = t
  · subst hst
    have hab : Inseparable a b := by
      rw [inseparable_iff_forall_isOpen]
      intro V hV
      have := hpq (Sigma.mk s '' V) (isOpenMap_sigmaMk V hV)
      simpa using this
    have := h s
    rw [hab.eq]
  · have := hpq (Set.range (Sigma.mk s)) isOpen_range_sigmaMk
    obtain ⟨c, hc⟩ := this.1 ⟨a, rfl⟩
    exact absurd (congrArg Sigma.fst hc) hst

/-- Engelking 2.2.7. A sum of `T₁`-spaces is a `T₁`-space. -/
theorem t1Space_sigma {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, T1Space (X s)) : T1Space (Σ s, X s) := by
  refine ⟨fun p => ?_⟩
  obtain ⟨s, a⟩ := p
  rw [isClosed_sum_iff]
  intro t
  by_cases hst : t = s
  · subst hst
    have := h t
    have : Sigma.mk t ⁻¹' {(⟨t, a⟩ : Σ s, X s)} = ({a} : Set (X t)) := by
      ext b
      simp
    rw [this]
    exact isClosed_singleton
  · have : Sigma.mk t ⁻¹' {(⟨s, a⟩ : Σ s, X s)} = (∅ : Set (X t)) := by
      ext b
      simp [hst]
    rw [this]
    exact isClosed_empty

/-- Engelking 2.2.7. A sum of `T₂`-spaces (Hausdorff spaces) is a `T₂`-space. -/
theorem t2Space_sigma {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, T2Space (X s)) : T2Space (Σ s, X s) := by
  have : ∀ s, T2Space (X s) := h
  exact Sigma.t2Space

/-- Engelking 2.2.7. A sum of regular (`T₃`) spaces is a regular space. -/
theorem isRegularSpace_sigma {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, IsRegularSpace (X s)) : IsRegularSpace (Σ s, X s) := by
  unfold IsRegularSpace
  refine ⟨t1Space_sigma (fun s => (h s).1), ?_⟩
  rintro ⟨s, a⟩ F hF hp
  have key : ∀ t : S, ∃ W₁ W₂ : Set (X t), IsOpen W₁ ∧ IsOpen W₂ ∧ W₁ ∩ W₂ = ∅ ∧
      (∀ b : X t, (⟨t, b⟩ : Σ s, X s) = ⟨s, a⟩ → b ∈ W₁) ∧
      (∀ b : X t, (⟨t, b⟩ : Σ s, X s) ∈ F → b ∈ W₂) := by
    intro t
    by_cases hst : t = s
    · subst hst
      obtain ⟨U₁, U₂, hU₁, hU₂, hx, hF₂, hdis⟩ :=
        (h t).2 a (Sigma.mk t ⁻¹' F) (hF.preimage continuous_sigmaMk) hp
      refine ⟨U₁, U₂, hU₁, hU₂, hdis, fun b hb => ?_, fun b hb => hF₂ hb⟩
      have : b = a := by simpa using hb
      rw [this]
      exact hx
    · exact ⟨∅, Set.univ, isOpen_empty, isOpen_univ, by simp,
        fun b hb => absurd (congrArg Sigma.fst hb) hst, fun b _ => Set.mem_univ b⟩
  choose W₁ W₂ hW₁ hW₂ hdis hx hF₂ using key
  refine ⟨{p : Σ t, X t | p.2 ∈ W₁ p.1}, {p : Σ t, X t | p.2 ∈ W₂ p.1},
    sigma_isOpen_fiber hW₁, sigma_isOpen_fiber hW₂, ?_, fun q hq => hF₂ q.1 q.2 hq, ?_⟩
  · exact hx s a rfl
  · exact Set.eq_empty_iff_forall_notMem.2 fun q hq =>
      (Set.eq_empty_iff_forall_notMem.1 (hdis q.1)) q.2 ⟨hq.1, hq.2⟩

/-- Engelking 2.2.7. A sum of Tychonoff (`T₃½`) spaces is a Tychonoff space. -/
theorem isTychonoff_sigma {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, IsTychonoff (X s)) : IsTychonoff (Σ s, X s) := by
  unfold IsTychonoff
  refine ⟨t1Space_sigma (fun s => (h s).1), ?_⟩
  rintro ⟨s, a⟩ F hF hp
  have key : ∀ t : S, ∃ f : X t → unitInterval, Continuous f ∧
      (∀ b : X t, (⟨t, b⟩ : Σ s, X s) = ⟨s, a⟩ → f b = 0) ∧
      (∀ b : X t, (⟨t, b⟩ : Σ s, X s) ∈ F → f b = 1) := by
    intro t
    by_cases hst : t = s
    · subst hst
      obtain ⟨f, hf, hf₀, hf₁⟩ :=
        (h t).2 a (Sigma.mk t ⁻¹' F) (hF.preimage continuous_sigmaMk) hp
      refine ⟨f, hf, fun b hb => ?_, fun b hb => hf₁ b hb⟩
      have : b = a := by simpa using hb
      rw [this]
      exact hf₀
    · exact ⟨fun _ => 1, continuous_const,
        fun b hb => absurd (congrArg Sigma.fst hb) hst, fun _ _ => rfl⟩
  choose f hf hf₀ hf₁ using key
  exact ⟨fun p => f p.1 p.2, continuous_sigma_iff.2 fun t => hf t,
    hf₀ s a rfl, fun y hy => hf₁ y.1 y.2 hy⟩

/-- Engelking 2.2.7. A sum of normal (`T₄`) spaces is a normal space. -/
theorem isNormalSpace_sigma {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, IsNormalSpace (X s)) : IsNormalSpace (Σ s, X s) := by
  unfold IsNormalSpace
  refine ⟨t1Space_sigma (fun s => (h s).1), fun A B hA hB hAB => ?_⟩
  have key : ∀ t : S, ∃ U V : Set (X t), IsOpen U ∧ IsOpen V ∧ U ∩ V = ∅ ∧
      (∀ b : X t, (⟨t, b⟩ : Σ s, X s) ∈ A → b ∈ U) ∧
      (∀ b : X t, (⟨t, b⟩ : Σ s, X s) ∈ B → b ∈ V) := by
    intro t
    have hdis : Sigma.mk t ⁻¹' A ∩ Sigma.mk t ⁻¹' B = ∅ := by
      rw [← Set.preimage_inter, hAB, Set.preimage_empty]
    obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
      (h t).2 _ _ (hA.preimage continuous_sigmaMk) (hB.preimage continuous_sigmaMk) hdis
    exact ⟨U, V, hU, hV, hUV, fun b hb => hAU hb, fun b hb => hBV hb⟩
  choose U V hU hV hUV hAU hBV using key
  refine ⟨{p : Σ t, X t | p.2 ∈ U p.1}, {p : Σ t, X t | p.2 ∈ V p.1},
    sigma_isOpen_fiber hU, sigma_isOpen_fiber hV,
    fun p hp => hAU p.1 p.2 hp, fun p hp => hBV p.1 p.2 hp, ?_⟩
  exact Set.eq_empty_iff_forall_notMem.2 fun q hq =>
    (Set.eq_empty_iff_forall_notMem.1 (hUV q.1)) q.2 ⟨hq.1, hq.2⟩

/-- Auxiliary: a subspace `M` of a sum is normal when each trace `M ∩ X t` is normal. -/
theorem isNormalSpace_subset_sigma {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (hT : T1Space (Σ s, X s)) (M : Set (Σ s, X s))
    (h : ∀ t, IsNormalSpace ↥(Sigma.mk t ⁻¹' M : Set (X t))) : IsNormalSpace M := by
  have := hT
  unfold IsNormalSpace
  refine ⟨inferInstance, fun A B hA hB hAB => ?_⟩
  obtain ⟨CA, hCA, rfl⟩ := isClosed_induced_iff.1 hA
  obtain ⟨CB, hCB, rfl⟩ := isClosed_induced_iff.1 hB
  have hD : ∀ (p : Σ s, X s) (hp : p ∈ M), p ∈ CA → p ∈ CB → False := fun p hp h1 h2 =>
    Set.eq_empty_iff_forall_notMem.1 hAB ⟨p, hp⟩ ⟨h1, h2⟩
  have key : ∀ t : S, ∃ W₁ W₂ : Set (X t), IsOpen W₁ ∧ IsOpen W₂ ∧
      (∀ b : X t, (⟨t, b⟩ : Σ s, X s) ∈ M → (⟨t, b⟩ : Σ s, X s) ∈ CA → b ∈ W₁) ∧
      (∀ b : X t, (⟨t, b⟩ : Σ s, X s) ∈ M → (⟨t, b⟩ : Σ s, X s) ∈ CB → b ∈ W₂) ∧
      (∀ b : X t, (⟨t, b⟩ : Σ s, X s) ∈ M → b ∈ W₁ → b ∈ W₂ → False) := by
    intro t
    let A_t : Set ↥(Sigma.mk t ⁻¹' M : Set (X t)) :=
      (fun b => (⟨t, b.1⟩ : Σ s, X s)) ⁻¹' CA
    let B_t : Set ↥(Sigma.mk t ⁻¹' M : Set (X t)) :=
      (fun b => (⟨t, b.1⟩ : Σ s, X s)) ⁻¹' CB
    have hA_t : IsClosed A_t :=
      hCA.preimage (continuous_sigmaMk.comp continuous_subtype_val)
    have hB_t : IsClosed B_t :=
      hCB.preimage (continuous_sigmaMk.comp continuous_subtype_val)
    have hdis : A_t ∩ B_t = ∅ :=
      Set.eq_empty_iff_forall_notMem.2 fun b hb => hD ⟨t, b.1⟩ b.2 hb.1 hb.2
    obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := (h t).2 A_t B_t hA_t hB_t hdis
    obtain ⟨W₁, hW₁, hW₁e⟩ := isOpen_induced_iff.1 hU
    obtain ⟨W₂, hW₂, hW₂e⟩ := isOpen_induced_iff.1 hV
    refine ⟨W₁, W₂, hW₁, hW₂, ?_, ?_, ?_⟩
    · intro b hbM hbA
      have hmem : (⟨b, hbM⟩ : ↥(Sigma.mk t ⁻¹' M : Set (X t))) ∈ Subtype.val ⁻¹' W₁ := by
        rw [hW₁e]
        exact hAU hbA
      exact hmem
    · intro b hbM hbB
      have hmem : (⟨b, hbM⟩ : ↥(Sigma.mk t ⁻¹' M : Set (X t))) ∈ Subtype.val ⁻¹' W₂ := by
        rw [hW₂e]
        exact hBV hbB
      exact hmem
    · intro b hbM hb1 hb2
      have m1 : (⟨b, hbM⟩ : ↥(Sigma.mk t ⁻¹' M : Set (X t))) ∈ Subtype.val ⁻¹' W₁ := hb1
      have m2 : (⟨b, hbM⟩ : ↥(Sigma.mk t ⁻¹' M : Set (X t))) ∈ Subtype.val ⁻¹' W₂ := hb2
      rw [hW₁e] at m1
      rw [hW₂e] at m2
      exact Set.eq_empty_iff_forall_notMem.1 hUV ⟨b, hbM⟩ ⟨m1, m2⟩
  choose W₁ W₂ hW₁ hW₂ hA' hB' hdis' using key
  refine ⟨Subtype.val ⁻¹' {p : Σ t, X t | p.2 ∈ W₁ p.1},
    Subtype.val ⁻¹' {p : Σ t, X t | p.2 ∈ W₂ p.1},
    (sigma_isOpen_fiber hW₁).preimage continuous_subtype_val,
    (sigma_isOpen_fiber hW₂).preimage continuous_subtype_val, ?_, ?_, ?_⟩
  · intro b hb
    exact hA' b.1.1 b.1.2 b.2 hb
  · intro b hb
    exact hB' b.1.1 b.1.2 b.2 hb
  · exact Set.eq_empty_iff_forall_notMem.2 fun b hb =>
      hdis' b.1.1 b.1.2 b.2 hb.1 hb.2

/-- Engelking 2.2.7. A sum of hereditarily normal (`T₅`) spaces is a `T₅`-space. -/
theorem isT5Space_sigma {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, IsT5Space (X s)) : IsT5Space (Σ s, X s) := by
  have hT : T1Space (Σ s, X s) :=
    t1Space_sigma (fun s => t1Space_of_hereditarilyNormal (h s))
  show IsHereditarilyNormal (Σ s, X s)
  rw [isHereditarilyNormal_iff]
  intro M
  exact isNormalSpace_subset_sigma hT M fun t => isHereditarilyNormal_iff.1 (h t) _

/-- Engelking 2.2.7. A sum of perfectly normal (`T₆`) spaces is a `T₆`-space. -/
theorem isT6Space_sigma {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, IsT6Space (X s)) : IsT6Space (Σ s, X s) := by
  have hN : IsNormalSpace (Σ s, X s) := isNormalSpace_sigma (fun s => (h s).1)
  show IsNormalSpace (Σ s, X s) ∧ ∀ F : Set (Σ s, X s), IsClosed F → IsGδ F
  refine ⟨hN, fun F hF => ?_⟩
  have hG : ∀ t : S, IsGδ (Sigma.mk t ⁻¹' F) := fun t =>
    (h t).2 _ (hF.preimage continuous_sigmaMk)
  choose O hO hOe using fun t => isGδ_iff_eq_iInter_nat.1 (hG t)
  rw [isGδ_iff_eq_iInter_nat]
  refine ⟨fun n => {p : Σ t, X t | p.2 ∈ O p.1 n}, fun n => sigma_isOpen_fiber (fun t => hO t n), ?_⟩
  ext p
  have := Set.ext_iff.1 (hOe p.1) p.2
  rw [Set.mem_iInter] at this
  simp only [Set.mem_iInter, Set.mem_ofPred_eq]
  exact this

end Engelking
