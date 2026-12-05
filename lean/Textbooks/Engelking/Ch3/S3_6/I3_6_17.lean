import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

/-! Helpers for 3.6.17, all stated for the Čech–Stone compactification `StoneCech ℕ` of the discrete `ℕ`. -/

/-- If `x` is in the closure of the image of `A` and also of the image of its complement, we get a
contradiction: the extension of the indicator function of `A` to `βℕ` is continuous and takes the value
`true` on the first closure and `false` on the second. -/
private lemma not_both_closures_stoneCech (A : Set ℕ) (x : StoneCech ℕ)
    (h₁ : x ∈ closure (stoneCechUnit '' A)) (h₂ : x ∈ closure (stoneCechUnit '' Aᶜ)) : False := by
  classical
  let f : ℕ → Bool := fun n => decide (n ∈ A)
  have hf : Continuous f := continuous_of_discreteTopology
  have hFc : Continuous (stoneCechExtend hf) := continuous_stoneCechExtend hf
  have hT₁ : closure (stoneCechUnit '' A) ⊆ stoneCechExtend hf ⁻¹' {true} := by
    apply closure_minimal
    · rintro _ ⟨n, hn, rfl⟩
      rw [mem_preimage, mem_singleton_iff, stoneCechExtend_stoneCechUnit hf n]
      simpa [f] using hn
    · exact isClosed_singleton.preimage hFc
  have hT₂ : closure (stoneCechUnit '' Aᶜ) ⊆ stoneCechExtend hf ⁻¹' {false} := by
    apply closure_minimal
    · rintro _ ⟨n, hn, rfl⟩
      rw [mem_preimage, mem_singleton_iff, stoneCechExtend_stoneCechUnit hf n]
      simpa [f] using hn
    · exact isClosed_singleton.preimage hFc
  have e₁ : stoneCechExtend hf x = true := hT₁ h₁
  have e₂ : stoneCechExtend hf x = false := hT₂ h₂
  rw [e₁] at e₂
  exact absurd e₂ (by decide)

/-- Density of the natural points: every neighbourhood of a point of `S` contains a point `stoneCechUnit a`
of `S` (here `S ⊇ range stoneCechUnit`, and `range stoneCechUnit` is dense in `βℕ`). -/
private lemma exists_nat_of_mem_nhds {S : Set (StoneCech ℕ)} (hS : range stoneCechUnit ⊆ S)
    {x : StoneCech ℕ} (hxS : x ∈ S) {G : Set S} (hG : G ∈ 𝓝 (⟨x, hxS⟩ : S)) :
    ∃ a : ℕ, ∃ h : stoneCechUnit a ∈ S, (⟨stoneCechUnit a, h⟩ : S) ∈ G := by
  obtain ⟨u, hu, hsub⟩ := (mem_nhds_subtype S _ G).1 hG
  obtain ⟨t, htu, ht, hxt⟩ := mem_nhds_iff.1 hu
  obtain ⟨y, ⟨a, rfl⟩, hy⟩ := Dense.exists_mem_open denseRange_stoneCechUnit ht ⟨x, hxt⟩
  exact ⟨a, hS ⟨a, rfl⟩, hsub (htu hy)⟩

/-- In `S = range stoneCechUnit ∪ {x}` with `x ∉ range stoneCechUnit`, a neighbourhood of `x` contains
natural points avoiding any prescribed finite set of naturals. -/
private lemma exists_nat_avoid {S : Set (StoneCech ℕ)} (hS : range stoneCechUnit ⊆ S)
    {x : StoneCech ℕ} (hxS : x ∈ S) (hx : x ∉ range stoneCechUnit)
    {V : Set S} (hV : V ∈ 𝓝 (⟨x, hxS⟩ : S)) (F : Set ℕ) (hF : F.Finite) :
    ∃ a : ℕ, a ∉ F ∧ ∃ h : stoneCechUnit a ∈ S, (⟨stoneCechUnit a, h⟩ : S) ∈ V := by
  have hclosed : IsClosed (stoneCechUnit '' F) := (hF.image _).isClosed
  have hopen : IsOpen (Subtype.val ⁻¹' (stoneCechUnit '' F)ᶜ : Set S) :=
    hclosed.isOpen_compl.preimage continuous_subtype_val
  have hmem : (⟨x, hxS⟩ : S) ∈ Subtype.val ⁻¹' (stoneCechUnit '' F)ᶜ := by
    rintro ⟨a, -, ha⟩
    exact hx ⟨a, ha⟩
  have hG : V ∩ Subtype.val ⁻¹' (stoneCechUnit '' F)ᶜ ∈ 𝓝 (⟨x, hxS⟩ : S) :=
    Filter.inter_mem hV (hopen.mem_nhds hmem)
  obtain ⟨a, h, hG'⟩ := exists_nat_of_mem_nhds hS hxS hG
  refine ⟨a, fun haF => hG'.2 ⟨a, haF, rfl⟩, h, hG'.1⟩

/-- Engelking 3.6.17 (general form): no subspace `S = range stoneCechUnit ∪ {x}` of `βℕ` with
`x ∉ range stoneCechUnit` is first-countable. -/
private lemma not_firstCountable_stoneCech (x : StoneCech ℕ) (hx : x ∉ range stoneCechUnit) :
    ¬ FirstCountable ↥(range stoneCechUnit ∪ {x}) := by
  intro hfc
  set S : Set (StoneCech ℕ) := range stoneCechUnit ∪ {x} with hSdef
  have hS : range stoneCechUnit ⊆ S := subset_union_left
  have hxS : x ∈ S := Or.inr rfl
  have hfct : FirstCountableTopology S := firstCountable_iff.1 hfc
  have := hfct.nhds_generated_countable (⟨x, hxS⟩ : S)
  obtain ⟨V, hV⟩ := (𝓝 (⟨x, hxS⟩ : S)).exists_antitone_basis
  -- Choose a strictly increasing sequence of natural numbers whose points lie in the nested neighbourhoods.
  have step : ∀ n k : ℕ, ∃ a : ℕ, k < a ∧ ∃ h : stoneCechUnit a ∈ S,
      (⟨stoneCechUnit a, h⟩ : S) ∈ V n := by
    intro n k
    obtain ⟨a, ha, hmem⟩ := exists_nat_avoid hS hxS hx (hV.mem n) (Set.Iic k) (Set.finite_Iic k)
    exact ⟨a, by simpa using ha, hmem⟩
  choose g hgk hgS hgV using step
  let a : ℕ → ℕ := fun n => Nat.rec (motive := fun _ => ℕ) (g 0 0) (fun m k => g (m + 1) k) n
  have ha_mem : ∀ n : ℕ, ∃ h : stoneCechUnit (a n) ∈ S,
      (⟨stoneCechUnit (a n), h⟩ : S) ∈ V n := by
    intro n
    cases n with
    | zero => exact ⟨hgS 0 0, hgV 0 0⟩
    | succ m => exact ⟨hgS (m + 1) (a m), hgV (m + 1) (a m)⟩
  have ha_strict : StrictMono a :=
    strictMono_nat_of_lt_succ fun n => hgk (n + 1) (a n)
  -- The two parity classes of the sequence have closures meeting at `x`.
  have hclos : ∀ r : ℕ, r < 2 → x ∈ closure (stoneCechUnit '' (a '' {m | m % 2 = r})) := by
    intro r hr
    rw [mem_closure_iff_nhds]
    intro W hW
    have hWS : Subtype.val ⁻¹' W ∈ 𝓝 (⟨x, hxS⟩ : S) :=
      continuous_subtype_val.continuousAt.preimage_mem_nhds hW
    obtain ⟨i, -, hi⟩ := (hV.toHasBasis.mem_iff).1 hWS
    obtain ⟨h, hmem⟩ := ha_mem (2 * i + r)
    have hmemi := hV.antitone (show i ≤ 2 * i + r by omega) hmem
    refine ⟨stoneCechUnit (a (2 * i + r)), hi hmemi, ⟨a (2 * i + r), ⟨2 * i + r, ?_, rfl⟩, rfl⟩⟩
    show (2 * i + r) % 2 = r
    omega
  -- Split the sequence into even and odd positions; the two images are disjoint.
  have hsub : a '' {m | m % 2 = 1} ⊆ (a '' {m | m % 2 = 0})ᶜ := by
    rintro _ ⟨m, hm, rfl⟩ ⟨n, hn, hnm⟩
    have hm' : m % 2 = 1 := hm
    have hn' : n % 2 = 0 := hn
    have := ha_strict.injective hnm
    subst this
    omega
  exact not_both_closures_stoneCech (a '' {m | m % 2 = 0}) x (hclos 0 (by norm_num))
    (closure_mono (image_mono hsub) (hclos 1 (by norm_num)))

/-- Engelking 3.6.17. For a point `x` of `βℕ` outside the copy of `ℕ` (that is, in the remainder `βℕ ∖ ℕ`),
the subspace `ℕ ∪ {x}` of `βℕ` is not first-countable (`Engelking.FirstCountable`, 1.1.D.first-countable).
Here `ℕ` is identified with its image under the embedding `c` of `betaCompactification ℕ hN`. -/
theorem not_firstCountable_range_union_singleton (hN : IsTychonoff ℕ)
    {x : (betaCompactification ℕ hN).Y} (hx : x ∉ Set.range (betaCompactification ℕ hN).c) :
    ¬ FirstCountable ↥(Set.range (betaCompactification ℕ hN).c ∪ {x}) :=
  not_firstCountable_stoneCech x hx

end Engelking
