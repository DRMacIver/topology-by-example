/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TrivialAutomorphisms.RealNames

/-!
# Diamond guesses for rows of real names

A single relation name on the first uncountable ordinal can list all the real
names in the range of an initial segment of a function on the second uncountable
ordinal. The choice of the relation name can be made in the ground model, so
diamond gives such lists on closed stages for each ground model function.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel OCAZFC MillerReflect PartitionForcing Book IndependentSplitting
  TrivialAutomorphisms

variable {M : Set ZFSet.{u}} [TransitiveModel M] {E F f g α a j : ZFSet.{u}}

/-- Row `a` of `F` copies the natural-number coordinates of the name numbered `j`. -/
private def Copies (M : Set ZFSet.{u}) [TransitiveModel M] (E F a j : ZFSet.{u}) : Prop :=
  ∀ r ∈ ocaNamesT M, ZFSet.pair j r ∈ E → ∀ k ∈ (ZFSet.omega : ZFSet.{u}),
    ∀ v ∈ cntSubsetsIn M (fsDomain M (aleph2In M)),
      ZFSet.pair (ZFSet.pair k ∅) v ∈ r → ZFSet.pair (ZFSet.pair a k) v ∈ F

/-- The rows copy precisely the names at indices related by `Γ` to some `i < α`. -/
private def Represents (M : Set ZFSet.{u}) [TransitiveModel M] (E α Γ F : ZFSet.{u}) : Prop :=
  (∀ a ∈ aleph1In M, ∃ i ∈ α, ∃ j ∈ aleph2In M, ZFSet.pair i j ∈ Γ ∧ Copies M E F a j) ∧
    ∀ i ∈ α, ∃ a ∈ aleph1In M, ∃ j ∈ aleph2In M, ZFSet.pair i j ∈ Γ ∧ Copies M E F a j

private theorem definable_represents (hE : RealNames M E) :
    Definable3 M (Represents M E) := by
  have he := hE.mem
  have h1 := aleph1In_mem (M := M)
  have h2 := aleph2In_mem (M := M)
  have ht := ocaNamesT_mem (M := M)
  have hk := cntSubsetsIn_mem (fsDomain_mem h2)
  have h0 := empty_mem M
  have hd : Definable3 M (Copies M E) := by unfold Copies; zfdef
  unfold Represents
  zfdef [hd]

private theorem copies_eval (hE : RealNames M E) (hF : F ∈ fsNicePreorders M)
    (ha : a ∈ aleph1In M) (hj : j ∈ aleph2In M) (hc : Copies M E F a j)
    (s k : ZFSet.{u}) (hk : k ∈ ZFSet.omega) :
    ZFSet.pair a k ∈ fsEvalRel M F s ↔ k ∈ realAt E s j := by
  have hr := hE.name_mem hj
  have hrF := ((mem_ocaNames codeIndex_mem).mp hr).2
  have hFF := ((mem_funsIn (prod_mem aleph1In_mem aleph1In_mem)
    (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp hF).2
  have hk' := pair_empty_mem_codeIndex hk
  have hk1 := omega_subset_aleph1In (M := M) hk
  have hp := hc _ hr (pair_apply_mem_of_isFunc hE.func hj) k hk _
    (apply_mem_codomain hrF hk') (pair_apply_mem_of_isFunc hrF hk')
  rw [mem_fsEvalRel, (pair_mem_iff_apply_eq hFF (ZFSet.pair_mem_prod.mpr ⟨ha, hk1⟩)).mp hp,
    realAt, ZFSet.mem_sep, and_iff_right ha, and_iff_right hk1, and_iff_right hk]

private theorem exists_raw (hE : RealNames M E) (hg : g ∈ M)
    (hgf : ZFSet.IsFunc (aleph2In M) (powersetIn M (ZFSet.prod (aleph2In M) (aleph2In M))) g) :
    ∃ raw ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) raw ∧
      ∀ α ∈ aleph2In M, (∃ F ∈ fsNicePreorders M, Represents M E α (apply g α) F) →
        Represents M E α (apply g α) (apply raw α) := by
  have h2 := aleph2In_mem (M := M)
  have hn := fsNicePreorders_mem (M := M)
  have hΓ := powersetIn_mem (prod_mem h2 h2)
  have hd := definable_represents hE
  obtain ⟨raw, hr, hrf, hrs⟩ := exists_selector_of_definable h2 hn
    (P := fun α F ↦ ∃ Γ ∈ powersetIn M (ZFSet.prod (aleph2In M) (aleph2In M)),
      ZFSet.pair α Γ ∈ g ∧ ((∃ F' ∈ fsNicePreorders M, Represents M E α Γ F') →
        Represents M E α Γ F)) (by zfdef [hd]) fun α hα ↦ by
      by_cases h : ∃ F' ∈ fsNicePreorders M, Represents M E α (apply g α) F'
      · obtain ⟨F, hF, H⟩ := h
        exact ⟨F, hF, _, apply_mem_codomain hgf hα, pair_apply_mem_of_isFunc hgf hα, fun _ ↦ H⟩
      · exact ⟨_, FSBook.empty_nice, _, apply_mem_codomain hgf hα,
          pair_apply_mem_of_isFunc hgf hα, fun H ↦ (h H).elim⟩
  refine ⟨raw, hr, hrf, fun α hα ↦ ?_⟩
  obtain ⟨Γ, -, h1, h⟩ := hrs α hα
  obtain rfl := (pair_mem_iff_eq_apply hgf hα).mp h1
  exact h

private theorem exists_representative (hE : RealNames M E) (hα : α ∈ aleph2In M)
    (hb : CountablyBounded M α) (hf : f ∈ M) (hff : ZFSet.IsFunc (aleph2In M) (aleph2In M) f) :
    ∃ F ∈ fsNicePreorders M, Represents M E α (restrict f α) F := by
  have he := hE.mem
  have h1 := aleph1In_mem (M := M)
  have h2 := aleph2In_mem (M := M)
  have ht := ocaNamesT_mem (M := M)
  have hk := cntSubsetsIn_mem (fsDomain_mem h2)
  have h0 := empty_mem M
  have hαM := trans h2 hα
  have hαs := isOrdinal_aleph2In.isTransitive _ hα
  obtain ⟨β, hβ⟩ := countablyBounded_nonempty hb
  obtain ⟨e, hem, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hαM h1 hβ
    (hasInjectionIn_of_mem_cardSuccIn h1 hα)
  have hd : Definable2 M (fun p v ↦ ∀ a ∈ aleph1In M, ∀ k ∈ (ZFSet.omega : ZFSet.{u}),
      p = ZFSet.pair a k → ∀ i ∈ α, ZFSet.pair a i ∈ e → ∀ j ∈ aleph2In M,
        ZFSet.pair i j ∈ f → ∀ r ∈ ocaNamesT M, ZFSet.pair j r ∈ E →
          ZFSet.pair (ZFSet.pair k ∅) v ∈ r) := by zfdef
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (prod_mem h1 h1) hk hd fun p hp ↦ by
    obtain ⟨a, ha, k, -, rfl⟩ := ZFSet.mem_prod.mp hp
    have hi := apply_mem_codomain hef ha
    have hj := apply_mem_codomain hff (hαs hi)
    have hr := ((mem_ocaNames codeIndex_mem).mp (hE.name_mem hj)).2
    by_cases hw : k ∈ ZFSet.omega
    · have hp' := pair_empty_mem_codeIndex hw
      refine ⟨_, apply_mem_codomain hr hp', fun a' _ k' _ h i _ hei j _ hfj r _ hEr ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      obtain rfl := (pair_mem_iff_eq_apply hef ha).mp hei
      obtain rfl := (pair_mem_iff_eq_apply hff (hαs hi)).mp hfj
      obtain rfl := (pair_mem_iff_eq_apply hE.func hj).mp hEr
      exact pair_apply_mem_of_isFunc hr hp'
    · refine ⟨_, apply_mem_codomain hr (pair_empty_mem_codeIndex ZFSet.omega_zero),
        fun a' _ k' hk' h ↦ ?_⟩
      exact (hw ((ZFSet.pair_inj.mp h).2.symm ▸ hk')).elim
  have hrow (a) (ha : a ∈ aleph1In M) (i) (hi : i ∈ α) (hai : ZFSet.pair a i ∈ e) :
      ∃ j ∈ aleph2In M, ZFSet.pair i j ∈ restrict f α ∧ Copies M E F a j := by
    have hj := apply_mem_codomain hff (hαs hi)
    have hij := pair_apply_mem_of_isFunc hff (hαs hi)
    refine ⟨_, hj, pair_mem_restrict.mpr ⟨hij, hi⟩, fun r hr her k hw v _ hv ↦ ?_⟩
    have hx := ZFSet.pair_mem_prod.mpr ⟨ha, omega_subset_aleph1In (M := M) hw⟩
    have hp := hFs _ hx a ha k hw rfl i hi hai _ hj hij r hr her
    have hrf := ((mem_ocaNames codeIndex_mem).mp hr).2
    exact (pair_mem_iff_eq_apply hFf hx).mpr ((isFunction_of_isFunc hrf).2 _ _ _ hv hp)
  refine ⟨F, (mem_funsIn (prod_mem h1 h1) hk).mpr ⟨hF, hFf⟩, fun a ha ↦ ?_, fun i hi ↦ ?_⟩
  · have hi := apply_mem_codomain hef ha
    exact ⟨_, hi, hrow a ha _ hi (pair_apply_mem_of_isFunc hef ha)⟩
  · obtain ⟨a, ha, hai⟩ := hes i hi
    exact ⟨a, ha, hrow a ha i hi hai⟩

/-- For every ground function numbering real names, the rows of the guessed relation at
a suitable closed stage copy exactly the initial segment of those names. The equality
of interpretations holds for every set of conditions. -/
public theorem exists_named_guesses (hE : RealNames M E) (hD : DiamondStatIn M) :
    ∃ raw ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) raw ∧
      ∀ f ∈ M, ZFSet.IsFunc (aleph2In M) (aleph2In M) f →
        ∀ P, ClosureTest M P → ∃ α ∈ aleph2In M, CountablyBounded M α ∧ ClosedFor P α ∧
          (∀ i ∈ α, apply f i ∈ α) ∧ ∀ s,
            (∀ a ∈ aleph1In M, ∃ i ∈ α, ∀ k ∈ (ZFSet.omega : ZFSet.{u}),
              ZFSet.pair a k ∈ fsEvalRel M (apply raw α) s ↔ k ∈ realAt E s (apply f i)) ∧
            ∀ i ∈ α, ∃ a ∈ aleph1In M, ∀ k ∈ (ZFSet.omega : ZFSet.{u}),
              ZFSet.pair a k ∈ fsEvalRel M (apply raw α) s ↔ k ∈ realAt E s (apply f i) := by
  obtain ⟨g, hg, hgf, hgs⟩ := exists_guessing_sequence hD
  obtain ⟨raw, hr, hrf, hrs⟩ := exists_raw hE hg hgf
  refine ⟨raw, hr, hrf, fun f hf hff P hp ↦ ?_⟩
  have ht := hp.and (ClosureTest.of_bound (R := fun i j ↦ ZFSet.pair i j ∈ f)
    (by zfdef) fun i hi ↦ ⟨_, apply_mem_codomain hff hi, pair_apply_mem_of_isFunc hff hi⟩)
  obtain ⟨α, hα, hb, hc, hgα⟩ := hgs f hf hff _ ht.definable ht.cofinal ht.mono
  have hs := isOrdinal_aleph2In.isTransitive _ hα
  have hF := apply_mem_codomain hrf hα
  have hrep := hrs α hα
  rw [hgα] at hrep
  obtain ⟨hleft, hright⟩ := hrep (exists_representative hE hα hb hf hff)
  refine ⟨α, hα, hb, ?_, ?_, fun s ↦ ?_⟩
  · intro β hβ
    obtain ⟨γ, hγ, hβγ, h, -⟩ := hc β hβ
    exact ⟨γ, hγ, hβγ, h⟩
  · intro i hi
    obtain ⟨γ, -, hiγ, -, h⟩ := hc i hi
    obtain ⟨j, hj, hij⟩ := h i hiγ
    exact (pair_mem_iff_eq_apply hff (hs hi)).mp hij ▸ hj
  · have hval (a) (ha : a ∈ aleph1In M) (i) (hi : i ∈ α)
        (hij : ∃ j ∈ aleph2In M, ZFSet.pair i j ∈ restrict f α ∧ Copies M E (apply raw α) a j) :
        ∀ k ∈ (ZFSet.omega : ZFSet.{u}),
          ZFSet.pair a k ∈ fsEvalRel M (apply raw α) s ↔ k ∈ realAt E s (apply f i) := by
      obtain ⟨j, hj, hij, hc⟩ := hij
      obtain rfl := (pair_mem_iff_eq_apply hff (hs hi)).mp (pair_mem_restrict.mp hij).1
      exact copies_eval hE hF ha hj hc s
    constructor
    · intro a ha
      obtain ⟨i, hi, hij⟩ := hleft a ha
      exact ⟨i, hi, hval a ha i hi hij⟩
    · intro i hi
      obtain ⟨a, ha, hij⟩ := hright i hi
      exact ⟨a, ha, hval a ha i hi hij⟩

end TopologyByExample.Forcing.Malykhin
