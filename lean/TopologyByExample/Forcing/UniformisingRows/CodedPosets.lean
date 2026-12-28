/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.MartinAxiom.Reduct
public import TopologyByExample.Forcing.QSetIteration.Apply
public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
public import TopologyByExample.Forcing.UniformisingRows.CodedClass

/-!
# Copies of reducts of posets of an inner model

Let `Q` be a reduct of a poset `Q₀` of an inner model `V`. If `Q₀` has size `ℵ₁` and is `σ`-centred
in `V`, then the copy of `Q` on `ω₁` is coded in `V`.

* `exists_codedNice`: the copies on `ω₁` of such posets, and of posets which settle all questions in
  a set, belong to the class `CodedNice`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]

/-- The code of compatibility of a poset of `V` under an injection into `ω₁`. -/
theorem exists_code_of_injection {W ω f i : ZFSet.{u}} (Q₀ : ForcingPoset V) (hW : W ∈ V)
    (hω : ω ∈ V) (h0 : ∅ ∈ ω) (hωW : ω ⊆ W) (hf : f ∈ V) (hff : ZFSet.IsFunc Q₀.P ω f) (hi : i ∈ V)
    (hii : IsInjection Q₀.P W i) :
    (∃ r ∈ powersetIn V (ZFSet.prod W W), ∀ p ∈ Q₀.P, ∀ q ∈ Q₀.P, Q₀.Compat p q ↔
      ∃ a ∈ W, ∃ b ∈ W, ZFSet.pair p a ∈ i ∧ ZFSet.pair q b ∈ i ∧ ZFSet.pair a b ∈ r) ∧
    ∃ g ∈ powersetIn V (ZFSet.prod W W), (∀ a ∈ W, ∃ n ∈ ω, ZFSet.pair a n ∈ g) ∧
      ∀ p ∈ Q₀.P, ∀ a n, ZFSet.pair p a ∈ i → ZFSet.pair a n ∈ g → ZFSet.pair p n ∈ f := by
  have hWW := prod_mem hW hW
  let R (a b : ZFSet.{u}) := ∃ p ∈ Q₀.P, ∃ q ∈ Q₀.P, ZFSet.pair p a ∈ i ∧ ZFSet.pair q b ∈ i ∧
    ∃ r ∈ Q₀.P, ZFSet.pair r p ∈ Q₀.le ∧ ZFSet.pair r q ∈ Q₀.le
  have hR : Definable2 V R :=
    ((PureDelta0.bex 2 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 2 5).and
      ((PureDelta0.pair_mem 0 3 5).and (PureDelta0.bex 4 ((PureDelta0.pair_mem 0 2 7).and
        (PureDelta0.pair_mem 0 1 7))))))).toDefinable2 (M := V) [Q₀.P, i, Q₀.le]
          (by simp [Q₀.P_mem, hi, Q₀.le_mem])).of_iff fun _ _ ↦ Iff.rfl
  let S (a n : ZFSet.{u}) := ∀ p ∈ Q₀.P, ZFSet.pair p a ∈ i → ZFSet.pair p n ∈ f
  have hS : Definable2 V S :=
    ((PureDelta0.ball 2 ((PureDelta0.pair_mem 0 1 4).imp (PureDelta0.pair_mem 0 2 5))).toDefinable2
      (M := V) [Q₀.P, i, f] (by simp [Q₀.P_mem, hi, hf])).of_iff fun _ _ ↦ Iff.rfl
  have hm {T : ZFSet.{u} → ZFSet.{u} → Prop} {B a b : ZFSet.{u}} :
      ZFSet.pair a b ∈ ZFSet.pairSep T W B ↔ a ∈ W ∧ b ∈ B ∧ T a b := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a', ha, b', hb, h, hab⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact ⟨ha, hb, hab⟩, fun ⟨h1, h2, h⟩ ↦ ⟨a, h1, b, h2, rfl, h⟩⟩
  have hs {T : ZFSet.{u} → ZFSet.{u} → Prop} {B : ZFSet.{u}} (hB : B ⊆ W) :
      ZFSet.pairSep T W B ⊆ ZFSet.prod W W := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hB hb⟩
  refine ⟨⟨_, (mem_powersetIn hWW).mpr ⟨pairSep_mem hR hW hW, hs fun _ h ↦ h⟩,
    fun p hp q hq ↦ ⟨fun h ↦ ?_, ?_⟩⟩, _, (mem_powersetIn hWW).mpr ⟨pairSep_mem hS hW hω, hs hωW⟩,
      fun a ha ↦ ?_, fun p hp a n hpa han ↦ (hm.mp han).2.2 p hp hpa⟩
  · obtain ⟨a, ha, -⟩ := hii.1.2 p hp
    obtain ⟨b, hb, -⟩ := hii.1.2 q hq
    have haW := (ZFSet.pair_mem_prod.mp (hii.1.1 ha)).2
    have hbW := (ZFSet.pair_mem_prod.mp (hii.1.1 hb)).2
    exact ⟨a, haW, b, hbW, ha, hb, hm.mpr ⟨haW, hbW, p, hp, q, hq, ha, hb, h⟩⟩
  · rintro ⟨a, ha, b, hb, hpa, hqb, h⟩
    obtain ⟨-, -, p', hp', q', hq', h1, h2, h⟩ := hm.mp h
    obtain rfl := hii.2 p hp p' hp' a ha hpa h1
    obtain rfl := hii.2 q hq q' hq' b hb hqb h2
    exact h
  · by_cases h : ∃ p ∈ Q₀.P, ZFSet.pair p a ∈ i
    · obtain ⟨p, hp, hpa⟩ := h
      obtain ⟨n, hn, -⟩ := hff.2 p hp
      have hnω := (ZFSet.pair_mem_prod.mp (hff.1 hn)).2
      refine ⟨n, hnω, hm.mpr ⟨ha, hnω, fun q hq hqa ↦ ?_⟩⟩
      obtain rfl := hii.2 p hp q hq a ha hpa hqa
      exact hn
    · exact ⟨∅, h0, hm.mpr ⟨ha, h0, fun p hp hpa ↦ (h ⟨p, hp, hpa⟩).elim⟩⟩

/-- Let `π` be a map from `ω₁` onto a ccc poset `Q`. If `Q`
is a reduct of a `σ`-centred poset of size `ℵ₁` in `V`, or if `Q` settles all questions in `I`, then
the relation on `ω₁` induced by `π` belongs to the class `CodedNice`. -/
theorem exists_codedNice (hVN : V ⊆ N) {d : EscapeData.{u}} (hd : d.In N)
    (h1 : aleph1In N = aleph1In V) (hW : d.W = aleph1In N) {I : ZFSet.{u}} {s : Prop} (hI : I ∈ N)
    (Q : ForcingPoset N) (hccc : HasCCC N Q)
    (hQ : (∃ Q₀ : ForcingPoset V, IsReduct Q₀ Q ∧ HasInjectionIn V Q₀.P (aleph1In V) ∧
      IsSigmaCentredIn V Q₀) ∨ (s ∧ SettlingPoset I Q)) {π l : ZFSet.{u}}
    (hπ : π ∈ N) (hπf : ZFSet.IsFunc (aleph1In V) Q.P π) (hπ0 : apply π ∅ = Q.one)
    (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In V, apply π ξ = p)
    (hls : l ⊆ ZFSet.prod (aleph1In V) (aleph1In V))
    (hl : ∀ ξ ∈ aleph1In V, ∀ η ∈ aleph1In V,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) :
    ∃ Y ∈ N, Y ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧
      CodedNice (powersetIn V (ZFSet.prod (aleph1In V) (aleph1In V)))
        (finSubsetsIn V (aleph1In V)) I s N (aleph1In V) l Y := by
  have hWV := aleph1In_mem (M := V)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hωW : ZFSet.omega ⊆ aleph1In V := omega_subset_aleph1In
  have hfin (A : ZFSet.{u}) (hA : A ∈ finSubsetsIn V (aleph1In V)) :=
    (mem_finSubsetsIn_iff hWV).mp hA
  have hle {R : ZFSet.{u}} (hR : R ⊆ ZFSet.prod (aleph1In V) (aleph1In V))
      (hRπ : ∀ ξ ∈ aleph1In V, ∀ η ∈ aleph1In V,
        ZFSet.pair ξ η ∈ R ↔ Q.Le (apply π ξ) (apply π η)) : R = l := by
    ext z
    constructor
    · intro hz
      obtain ⟨ξ, hξ, η, hη, rfl⟩ := ZFSet.mem_prod.mp (hR hz)
      exact (hl ξ hξ η hη).mpr ((hRπ ξ hξ η hη).mp hz)
    · intro hz
      obtain ⟨ξ, hξ, η, hη, rfl⟩ := ZFSet.mem_prod.mp (hls hz)
      exact (hRπ ξ hξ η hη).mpr ((hl ξ hξ η hη).mp hz)
  have hdW : d.W = aleph1In V := hW.trans h1
  rcases hQ with ⟨Q₀, hred, ⟨i, hi, hii⟩, hc⟩ | ⟨hs, hS⟩
  · obtain ⟨f, hf, hff, hfc⟩ := isSigmaCentredIn_iff_exists_colouring.mp hc
    -- the preorder is bounded
    obtain ⟨R, -, hRs, hR, c, -, -, e, -, -, hbd, -⟩ := exists_pullback (d := d)
      (Fn := finSubsetsIn V (aleph1In V)) (I := ∅) (s := True) hd hW
      (fun A hA ↦ hdW ▸ hfin A hA) (empty_mem N) Q hccc (.inr ⟨trivial, fun E _ _ p hp ↦
        ⟨p, Q.le_refl p hp, fun i hi ↦ (ZFSet.notMem_empty i hi).elim⟩⟩) hπ (hdW ▸ hπf) hπ0
          (hdW ▸ hπs)
    rw [hdW] at hRs hR hbd
    obtain rfl := hle hRs hR
    have hπ₀ : ZFSet.IsFunc (aleph1In V) Q₀.P π := ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hπf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hred.subset hb⟩, hπf.2⟩
    obtain ⟨e, he, hef, hei⟩ :=
      exists_comp (hVN hWV) (hVN Q₀.P_mem) hπ hπ₀ (hVN hWV) (hVN hi) hii.1
    obtain ⟨⟨r, hr, hrc⟩, g, hg, hgt, hgf⟩ :=
      exists_code_of_injection Q₀ hWV hω ZFSet.omega_zero hωW hf hff hi hii
    have hπP {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) : apply π ξ ∈ Q.P := apply_mem_codomain hπf hξ
    refine ⟨e, he, hef.1, hbd, .inl ⟨hef, ⟨r, hr, fun ξ hξ η hη ↦ ?_⟩, g, hg, hgt,
      fun n hn A hA hAn ↦ ?_⟩⟩
    · have h := hrc _ (hred.subset (hπP hξ)) _ (hred.subset (hπP hη))
      rw [← hred.compat_iff (hπP hξ) (hπP hη)] at h
      refine Iff.trans ⟨?_, ?_⟩ (h.trans (exists_congr fun a ↦ and_congr_right fun _ ↦
        exists_congr fun b ↦ and_congr_right fun _ ↦ and_congr (hei ξ hξ a).symm
          (and_congr (hei η hη b).symm Iff.rfl)))
      · rintro ⟨ρ, hρ, h1, h2⟩
        exact ⟨_, hπP hρ, (hl ρ hρ ξ hξ).mp h1, (hl ρ hρ η hη).mp h2⟩
      · rintro ⟨q, hq, h1, h2⟩
        obtain ⟨ρ, hρ, rfl⟩ := hπs q hq
        exact ⟨ρ, hρ, (hl ρ hρ ξ hξ).mpr h1, (hl ρ hρ η hη).mpr h2⟩
    · obtain ⟨hAW, hAf⟩ := hfin A hA
      obtain ⟨q, hq, hqA⟩ := hred.exists_le (hfc n hn) (hAf.image (apply π)) (by
        rintro _ ⟨ξ, hξ, rfl⟩
        obtain ⟨a, -, ha, han⟩ := hAn ξ hξ
        exact ⟨hπP (hAW hξ), hgf _ (hred.subset (hπP (hAW hξ))) a n
          ((hei ξ (hAW hξ) a).mp ha) han⟩)
      obtain ⟨ζ, hζ, rfl⟩ := hπs q hq
      exact ⟨ζ, hζ, fun ξ hξ ↦ (hl ζ hζ ξ (hAW hξ)).mpr (hqA _ ⟨ξ, hξ, rfl⟩)⟩
  · obtain ⟨R, -, hRs, hR, c, -, -, e, -, -, hbd, h⟩ := exists_pullback
      (d := ⟨d.W, d.l, d.L, ∅, ∅⟩)
      (Fn := {∅}) (I := I) (s := s) ⟨hd.W, hd.l, hd.L, empty_mem N, empty_mem N, hd.func⟩ hW
      (fun A hA ↦ by
        rw [ZFSet.mem_singleton.mp hA]
        exact ⟨ZFSet.empty_subset _, by simp⟩) hI Q hccc (.inr ⟨hs, hS⟩) hπ (hdW ▸ hπf) hπ0
          (hdW ▸ hπs)
    change R ⊆ ZFSet.prod d.W d.W at hRs
    change ∀ ξ ∈ d.W, ∀ η ∈ d.W, _ at hR
    change BoundedPreorder N d.W R at hbd
    rw [hdW] at hRs hR hbd
    obtain rfl := hle hRs hR
    have h0 : ∅ ∈ aleph1In V := hωW ZFSet.omega_zero
    refine ⟨∅, empty_mem N, ZFSet.empty_subset _, hbd, .inr ⟨hs, ?_⟩⟩
    rcases h with ⟨hL, -⟩ | ⟨-, h⟩
    · obtain ⟨z, hz, -⟩ := hL.label.2 ∅ (hdW ▸ h0)
      exact (ZFSet.notMem_empty z (ZFSet.pair_mem_prod.mp (hL.label.1 hz)).2).elim
    · exact hdW ▸ h

end TopologyByExample.Forcing
