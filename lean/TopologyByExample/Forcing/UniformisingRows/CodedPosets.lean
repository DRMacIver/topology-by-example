/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.NSVGammaNDefs
public import TopologyByExample.Forcing.QSetIteration.Apply
public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
public import TopologyByExample.Forcing.UniformisingRows.CodedClass
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Layer025
import all TopologyByExample.Forcing.QSetIteration.Apply

/-!
# Reductions of posets of an inner model

Let `Q₀` be a poset in an inner model `V`, and let `Q` be a poset in a larger model which consists
of conditions of `Q₀`, such that each condition `r` of `Q₀` has a reduction in `Q`, which is
below each condition of `Q` above `r`. Then conditions of `Q` are compatible in `Q` if and only if
they are compatible in `Q₀`. If `Q₀` has size `ℵ₁` and is `σ`-centred in `V`, then `Q` is
`σ`-centred, and its copy on `ω₁` is coded in `V`.

* `IsReduct`: the relation between `Q₀` and `Q`.
* `IsReduct.hasCCC`: these posets are ccc.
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

/-- The poset `Q` consists of conditions of `Q₀`, and each condition of `Q₀` has a reduction in `Q`.
-/
structure IsReduct (Q₀ : ForcingPoset V) (Q : ForcingPoset N) : Prop where
  subset : Q.P ⊆ Q₀.P
  le : ∀ p q, Q.Le p q → Q₀.Le p q
  reduce : ∀ r ∈ Q₀.P, ∃ r' ∈ Q.P, ∀ p ∈ Q.P, Q₀.Le r p → Q.Le r' p

/-- The two notions of finite subsets in a model agree. -/
theorem nsvFinSubsetsIn_eq {A : ZFSet.{u}} (hA : A ∈ V) :
    nsvFinSubsetsIn V A = b3FinSubsetsIn V A :=
  ZFSet.ext fun _ ↦ (mem_nsvFinSubsetsIn hA).trans (mem_b3FinSubsetsIn hA).symm

/-- A finite set of conditions with one colour has a lower bound in a reduct. -/
private theorem IsReduct.exists_le {Q₀ : ForcingPoset V} {Q : ForcingPoset N} (h : IsReduct Q₀ Q)
    {f n : ZFSet.{u}} (hc : ∀ F ∈ nsvFinSubsetsIn V Q₀.P, (∀ p ∈ F, ZFSet.pair p n ∈ f) →
      ∃ r ∈ Q₀.P, ∀ p ∈ F, Q₀.Le r p) {S : Set ZFSet.{u}} (hS : S.Finite)
    (hSQ : ∀ p ∈ S, p ∈ Q.P ∧ ZFSet.pair p n ∈ f) : ∃ r ∈ Q.P, ∀ p ∈ S, Q.Le r p := by
  have hm (p : ZFSet.{u}) : p ∈ ZFSet.sep (· ∈ S) Q₀.P ↔ p ∈ S := by
    rw [ZFSet.mem_sep]
    exact ⟨fun h ↦ h.2, fun hp ↦ ⟨h.subset (hSQ p hp).1, hp⟩⟩
  obtain ⟨r, hr, hrS⟩ := hc (ZFSet.sep (· ∈ S) Q₀.P) (by
    rw [nsvFinSubsetsIn_eq Q₀.P_mem, mem_finSubsetsIn_iff Q₀.P_mem]
    exact ⟨ZFSet.sep_subset, hS.subset fun p hp ↦ (hm p).mp hp⟩)
      fun p hp ↦ (hSQ p ((hm p).mp hp)).2
  obtain ⟨r', hr', h'⟩ := h.reduce r hr
  exact ⟨r', hr', fun p hp ↦ h' p (hSQ p hp).1 (hrS p ((hm p).mpr hp))⟩

/-- Compatibility in a reduct is compatibility in the original poset. -/
theorem IsReduct.compat_iff {Q₀ : ForcingPoset V} {Q : ForcingPoset N} (h : IsReduct Q₀ Q)
    {p q : ZFSet.{u}} (hp : p ∈ Q.P) (hq : q ∈ Q.P) : Q.Compat p q ↔ Q₀.Compat p q := by
  constructor
  · rintro ⟨r, hr, h1, h2⟩
    exact ⟨r, h.subset hr, h.le _ _ h1, h.le _ _ h2⟩
  · rintro ⟨r, hr, h1, h2⟩
    obtain ⟨r', hr', h'⟩ := h.reduce r hr
    exact ⟨r', hr', h' p hp h1, h' q hq h2⟩

/-- A reduct of a `σ`-centred poset is ccc. -/
theorem IsReduct.hasCCC (hVN : V ⊆ N) {Q₀ : ForcingPoset V} {Q : ForcingPoset N}
    (h : IsReduct Q₀ Q) (hc : nsvIsSigmaCentredIn V Q₀) : HasCCC N Q := by
  obtain ⟨f, hf, hff, hfc⟩ := hc
  intro A hA hanti
  have hAs : A ⊆ Q₀.P := fun p hp ↦ h.subset (hanti.1 hp)
  refine ⟨restrict f A, restrict_mem (hVN hf) hA, ⟨fun z hz ↦ ?_, fun p hp ↦ ?_⟩,
    fun p hp q hq n hn h1 h2 ↦ ?_⟩
  · obtain ⟨hz, p, hp, y, rfl⟩ := mem_restrict.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hp, (ZFSet.pair_mem_prod.mp (hff.1 hz)).2⟩
  · obtain ⟨y, hy, hu⟩ := hff.2 p (hAs hp)
    exact ⟨y, mem_restrict.mpr ⟨hy, p, hp, y, rfl⟩, fun y' hy' ↦ hu y' (mem_restrict.mp hy').1⟩
  · by_contra hne
    obtain ⟨r, hr, hrS⟩ := h.exists_le (hfc n hn) (Set.toFinite {p, q}) fun x hx ↦ by
      rcases hx with rfl | rfl
      exacts [⟨hanti.1 hp, (mem_restrict.mp h1).1⟩, ⟨hanti.1 hq, (mem_restrict.mp h2).1⟩]
    exact hanti.2 p hp q hq hne ⟨r, hr, hrS p (.inl rfl), hrS q (.inr rfl)⟩

/-- The code of compatibility of a poset of `V` under an injection into `ω₁`. -/
private theorem exists_code {W ω f i : ZFSet.{u}} (Q₀ : ForcingPoset V) (hW : W ∈ V)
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

/-- **Copies on `ω₁` belong to the class.** Let `π` be a map from `ω₁` onto a ccc poset `Q`. If `Q`
is a reduct of a `σ`-centred poset of size `ℵ₁` in `V`, or if `Q` settles all questions in `I`, then
the relation on `ω₁` induced by `π` belongs to the class `CodedNice`. -/
theorem exists_codedNice (hVN : V ⊆ N) {d : EscapeData.{u}} (hd : d.In N)
    (h1 : aleph1In N = aleph1In V) (hW : d.W = aleph1In N) {I : ZFSet.{u}} {s : Prop} (hI : I ∈ N)
    (Q : ForcingPoset N) (hccc : HasCCC N Q)
    (hQ : (∃ Q₀ : ForcingPoset V, IsReduct Q₀ Q ∧ HasInjectionIn V Q₀.P (aleph1In V) ∧
      nsvIsSigmaCentredIn V Q₀) ∨ (s ∧ SettlingPoset I Q)) {π l : ZFSet.{u}}
    (hπ : π ∈ N) (hπf : ZFSet.IsFunc (aleph1In V) Q.P π) (hπ0 : apply π ∅ = Q.one)
    (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In V, apply π ξ = p)
    (hls : l ⊆ ZFSet.prod (aleph1In V) (aleph1In V))
    (hl : ∀ ξ ∈ aleph1In V, ∀ η ∈ aleph1In V,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) :
    ∃ Y ∈ N, Y ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧
      CodedNice (powersetIn V (ZFSet.prod (aleph1In V) (aleph1In V)))
        (b3FinSubsetsIn V (aleph1In V)) I s N (aleph1In V) l Y := by
  have hWV := aleph1In_mem (M := V)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hωW : ZFSet.omega ⊆ aleph1In V := omega_subset_aleph1In
  have hfin (A : ZFSet.{u}) (hA : A ∈ b3FinSubsetsIn V (aleph1In V)) :=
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
  rcases hQ with ⟨Q₀, hred, ⟨i, hi, hii⟩, f, hf, hff, hfc⟩ | ⟨hs, hS⟩
  · -- the preorder is bounded
    obtain ⟨R, -, hRs, hR, c, -, -, e, -, -, hbd, -⟩ := exists_pullback (d := d)
      (Fn := b3FinSubsetsIn V (aleph1In V)) (I := ∅) (s := True) hd hW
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
      exists_code Q₀ hWV hω ZFSet.omega_zero hωW hf hff hi hii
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
