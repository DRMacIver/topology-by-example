/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Arith
public import TopologyByExample.Forcing.MeasuredQSet.Numbers
public import TopologyByExample.Forcing.PartitionForcing.Width
import all TopologyByExample.Forcing.CreatureQSet.Numbers
import TopologyByExample.Forcing.PartitionTight.Row
import TopologyByExample.Forcing.CreatureQSet.Primitive
import Mathlib.Computability.Primrec.List

/-!
# Measured creatures in transitive models

A family of sets of labels which gives nearly the expected number of labels to all patterns on few
points can be chosen in every transitive model, since this property is arithmetical. Then being a
measured creature is an arithmetical property as well, and it is given by a set in the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MeasuredQSet

open PartitionTight TransitiveModel PartitionForcing CreatureQSet Encodable

variable {γ : Type*} [Primcodable γ] {𝒩 : Set (Set ℕ)}

private theorem primrec_pow₂ : Primrec₂ fun a b : ℕ ↦ a ^ b := Primrec₂.unpaired'.mp Nat.Primrec.pow

/-- The number of labels in a given set with a behaviour given by a list is arithmetical. -/
private theorem ar_sel (h𝒩 : ArithClosed 𝒩) {Q : γ → ℕ → Prop} {R : γ → ℕ → ℕ → Prop}
    (hQ : Ar 𝒩 fun p : γ × ℕ ↦ Q p.1 p.2) (hR : Ar 𝒩 fun p : γ × ℕ × ℕ ↦ R p.1 p.2.1 p.2.2) :
    Ar 𝒩 fun q : γ × List ℕ × List ℕ × ℕ ↦
      HasCard {d | Q q.1 d ∧ ∀ p : ℕ, p ∈ q.2.1 → (R q.1 d p ↔ p ∈ q.2.2.1)} q.2.2.2 := by
  obtain ⟨Q', hQ', hQi⟩ : ∃ P : γ × ℕ → Prop, Ar 𝒩 P ∧ ∀ a x, Q a x ↔ P (a, x) :=
    ⟨_, hQ, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨R', hR', hRi⟩ : ∃ P : γ × ℕ × ℕ → Prop, Ar 𝒩 P ∧ ∀ a x y, R a x y ↔ P (a, x, y) :=
    ⟨_, hR, fun _ _ _ ↦ Iff.rfl⟩
  simp only [hQi, hRi]
  refine ar_hasCard h𝒩 (R := fun (q : γ × List ℕ × List ℕ × ℕ) d ↦ Q' (q.1, d) ∧
    ∀ p : ℕ, p ∈ q.2.1 → (R' (q.1, d, p) ↔ p ∈ q.2.2.1)) ?_ (by arith h𝒩)
  simp only [iff_def]
  arith h𝒩 [hQ', hR']

/-- The number of members of a list is arithmetical. -/
private theorem ar_card (h𝒩 : ArithClosed 𝒩) :
    Ar 𝒩 fun q : List ℕ × ℕ ↦ HasCard {x | x ∈ q.1} q.2 :=
  ar_hasCard h𝒩 (R := fun (q : List ℕ × ℕ) x ↦ x ∈ q.1) (by arith h𝒩) (by arith h𝒩)

private theorem hasCard_list {l : List ℕ} {c : ℕ} : HasCard {x | x ∈ l} c ↔ l.toFinset.card = c :=
  hasCard_iff fun _ ↦ List.mem_toFinset

private theorem hasCard_sel {Q : ℕ → Prop} {R : ℕ → ℕ → Prop} {O : Finset ℕ}
    (hO : ∀ d, d ∈ O ↔ Q d) {s t : List ℕ} {c : ℕ} :
    HasCard {d | Q d ∧ ∀ p : ℕ, p ∈ s → (R d p ↔ p ∈ t)} c ↔
      (sel R s.toFinset (fun p ↦ p ∈ t) O).card = c :=
  hasCard_iff fun d ↦ by simp [mem_sel, hO]

/-- Every property of numbers can be described by a list, on a finite set. -/
private theorem exists_list (s : Finset ℕ) (σ : ℕ → Prop) : ∃ t : List ℕ, ∀ p ∈ s, σ p ↔ p ∈ t := by
  classical exact ⟨(s.filter σ).toList, fun p hp ↦ by simp [hp]⟩

private theorem exists_eq_toFinset (s : Finset ℕ) : ∃ l : List ℕ, l.toFinset = s :=
  ⟨s.toList, s.toList_toFinset⟩

/-- Being a uniform family of sets is arithmetical. -/
private theorem ar_uniform (h𝒩 : ArithClosed 𝒩) :
    Ar 𝒩 fun q : ℕ × List (ℕ × ℕ) ↦ Uniform (Num.P q.1) (labels q.1) (patt q.1) q.1
      fun d a ↦ (d, a) ∈ q.2 := by
  have hP := Primrec.nat_iff.mpr Num.primrec_P
  have hN := Primrec.nat_iff.mpr primrec_labels
  have hM := Primrec.nat_iff.mpr primrec_patt
  have h1 := ar_sel h𝒩 (γ := ℕ × List (ℕ × ℕ)) (Q := fun q d ↦ d < labels q.1)
    (R := fun q d a ↦ (d, a) ∈ q.2) (by arith h𝒩 [hN]) (by arith h𝒩)
  obtain ⟨S, hS, hSi⟩ : ∃ S : (ℕ × List (ℕ × ℕ)) × List ℕ × List ℕ × ℕ → Prop, Ar 𝒩 S ∧
      ∀ q s t c, S (q, s, t, c) ↔ (sel (fun d a ↦ (d, a) ∈ q.2) s.toFinset (fun p ↦ p ∈ t)
        (Finset.range (labels q.1))).card = c :=
    ⟨_, h1, fun _ _ _ _ ↦ hasCard_sel fun _ ↦ Finset.mem_range⟩
  obtain ⟨K, hK, hKi⟩ : ∃ K : List ℕ × ℕ → Prop, Ar 𝒩 K ∧ ∀ l c, K (l, c) ↔ l.toFinset.card = c :=
    ⟨_, ar_card h𝒩, fun _ _ ↦ hasCard_list⟩
  have : Ar 𝒩 fun q : ℕ × List (ℕ × ℕ) ↦ ∀ (s t : List ℕ) (c c' : ℕ),
      (∀ p : ℕ, p ∈ s → p < Num.P q.1) → K (s, c) → c ≤ patt q.1 → S (q, s, t, c') →
        2 ^ (q.1 + 6) * labels q.1 ≤ 2 ^ (q.1 + 6) * (2 ^ c * c') + labels q.1 ∧
        2 ^ (q.1 + 6) * (2 ^ c * c') ≤ (2 ^ (q.1 + 6) + 1) * labels q.1 := by
    arith h𝒩 [hS, hK, hP, hN, hM, Primrec.nat_mul, primrec_pow₂]
  refine this.of_iff fun ⟨j, L⟩ ↦ ?_
  simp only [hSi, hKi]
  constructor
  · intro h
    have key (s) (hs : s ⊆ Finset.range (Num.P j)) (hc : s.card ≤ patt j) (σ : ℕ → Prop) :
        2 ^ (j + 6) * labels j ≤
          2 ^ (j + 6) * (2 ^ s.card * (sel (fun d a ↦ (d, a) ∈ L) s σ
            (Finset.range (labels j))).card) + labels j ∧
        2 ^ (j + 6) * (2 ^ s.card * (sel (fun d a ↦ (d, a) ∈ L) s σ
          (Finset.range (labels j))).card) ≤ (2 ^ (j + 6) + 1) * labels j := by
      obtain ⟨l, rfl⟩ := exists_eq_toFinset s
      obtain ⟨t, ht⟩ := exists_list l.toFinset σ
      have h2 := h l t _ _ (fun p hp ↦ Finset.mem_range.mp (hs (List.mem_toFinset.mpr hp))) rfl
        hc rfl
      rw [← sel_congr ht] at h2
      exact h2
    exact ⟨fun s hs hc σ ↦ (key s hs hc σ).1, fun s hs hc σ ↦ (key s hs hc σ).2⟩
  · rintro ⟨h1, h2⟩ s t _ _ hs rfl hc rfl
    have hs' : s.toFinset ⊆ Finset.range (Num.P j) := fun p hp ↦
      Finset.mem_range.mpr (hs p (List.mem_toFinset.mp hp))
    exact ⟨h1 _ hs' hc _, h2 _ hs' hc _⟩

/-- Uniform families of sets can be chosen arithmetically. -/
theorem exists_ar_uniform (h𝒩 : ArithClosed 𝒩) : ∃ r : ℕ → ℕ → ℕ → Prop,
    (∀ j, Uniform (Num.P j) (labels j) (patt j) j (r j)) ∧
      Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ r p.1 p.2.1 p.2.2 := by
  classical
  obtain ⟨U, hU, hUi⟩ : ∃ U : ℕ × List (ℕ × ℕ) → Prop, Ar 𝒩 U ∧ ∀ j L, U (j, L) ↔
      Uniform (Num.P j) (labels j) (patt j) j fun d a ↦ (d, a) ∈ L :=
    ⟨_, ar_uniform h𝒩, fun _ _ ↦ Iff.rfl⟩
  have hex (j : ℕ) : ∃ L, U (j, L) := by
    obtain ⟨r, hr⟩ := exists_uniform_labels j
    let F := ((Finset.range (labels j)) ×ˢ (Finset.range (Num.P j))).filter fun q ↦ r q.1 q.2
    refine ⟨F.toList, (hUi j _).mpr ?_⟩
    have h (s) (hs : s ⊆ Finset.range (Num.P j)) (σ : ℕ → Prop) :
        sel (fun d a ↦ (d, a) ∈ F.toList) s σ (Finset.range (labels j)) =
          sel r s σ (Finset.range (labels j)) := Finset.ext fun d ↦ by
      rw [mem_sel, mem_sel]
      refine and_congr_right fun hd ↦ forall₂_congr fun p hp ↦ ?_
      have := hs hp
      simp only [F, Finset.mem_toList, Finset.mem_filter, Finset.mem_product, hd, this, true_and]
    exact ⟨fun s hs hc σ ↦ h s hs σ ▸ hr.lower s hs hc σ,
      fun s hs hc σ ↦ h s hs σ ▸ hr.upper s hs hc σ⟩
  obtain ⟨f, -, hf, hfA⟩ := Ar.exists_seq h𝒩 (R := fun j _ v ↦ ∃ L, U (j, L) ∧ encode L = v)
    (by arith h𝒩 [hU]) fun j _ ↦ let ⟨L, hL⟩ := hex j; ⟨_, L, hL, rfl⟩
  refine ⟨fun j d a ↦ ∃ L : List (ℕ × ℕ), f (j + 1) = encode L ∧ (d, a) ∈ L, fun j ↦ ?_, ?_⟩
  · obtain ⟨L, hL, he⟩ := hf j
    have : (fun d a ↦ ∃ L' : List (ℕ × ℕ), f (j + 1) = encode L' ∧ (d, a) ∈ L') =
        fun d a ↦ (d, a) ∈ L := by
      funext d a
      refine propext ⟨fun ⟨L', h1, h2⟩ ↦ ?_, fun h ↦ ⟨L, he.symm, h⟩⟩
      rwa [encode_injective (he.trans h1)]
    exact (congrArg (Uniform (Num.P j) (labels j) (patt j) j) this).mpr ((hUi j L).mp hL)
  · obtain ⟨F, hF, hFi⟩ : ∃ F : ℕ × ℕ → Prop, Ar 𝒩 F ∧ ∀ j v, f j = v ↔ F (j, v) :=
      ⟨_, hfA, fun _ _ ↦ Iff.rfl⟩
    simp only [hFi]
    arith h𝒩 [hF]

/-- **Being a measured creature is arithmetical.** -/
theorem ar_creature (h𝒩 : ArithClosed 𝒩) {r : ℕ → ℕ → ℕ → Prop}
    (hr : Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ r p.1 p.2.1 p.2.2) :
    Ar 𝒩 fun q : ℕ × ℕ × List ℕ ↦ Creature (Num.P q.1) (labels q.1) (r q.1) q.1 (Num.C q.1)
      q.2.1 q.2.2.toFinset := by
  have hP := Primrec.nat_iff.mpr Num.primrec_P
  have hN := Primrec.nat_iff.mpr primrec_labels
  have hC := Num.primrec_C'
  obtain ⟨R, hR, hRi⟩ : ∃ R : ℕ × ℕ × ℕ → Prop, Ar 𝒩 R ∧ ∀ j d a, r j d a ↔ R (j, d, a) :=
    ⟨_, hr, fun _ _ _ ↦ Iff.rfl⟩
  have h1 := ar_sel h𝒩 (γ := ℕ) (Q := fun j d ↦ d < labels j) (R := fun j d a ↦ R (j, d, a))
    (by arith h𝒩 [hN]) (by arith h𝒩 [hR])
  have h2 := ar_sel h𝒩 (γ := ℕ × List ℕ) (Q := fun q d ↦ d ∈ q.2)
    (R := fun q d a ↦ R (q.1, d, a)) (by arith h𝒩) (by arith h𝒩 [hR])
  obtain ⟨S, hS, hSi⟩ : ∃ S : ℕ × List ℕ × List ℕ × ℕ → Prop, Ar 𝒩 S ∧
      ∀ j s t c, S (j, s, t, c) ↔ (sel (r j) s.toFinset (fun p ↦ p ∈ t)
        (Finset.range (labels j))).card = c :=
    ⟨_, h1, fun j _ _ _ ↦ (hasCard_sel fun _ ↦ Finset.mem_range).trans (by
      rw [show r j = _ from funext₂ fun d a ↦ propext (hRi j d a)])⟩
  obtain ⟨S', hS', hSi'⟩ : ∃ S : (ℕ × List ℕ) × List ℕ × List ℕ × ℕ → Prop, Ar 𝒩 S ∧
      ∀ j l s t c, S ((j, l), s, t, c) ↔ (sel (r j) s.toFinset (fun p ↦ p ∈ t)
        l.toFinset).card = c :=
    ⟨_, h2, fun j _ _ _ _ ↦ (hasCard_sel fun _ ↦ List.mem_toFinset).trans (by
      rw [show r j = _ from funext₂ fun d a ↦ propext (hRi j d a)])⟩
  obtain ⟨K, hK, hKi⟩ : ∃ K : List ℕ × ℕ → Prop, Ar 𝒩 K ∧ ∀ l c, K (l, c) ↔ l.toFinset.card = c :=
    ⟨_, ar_card h𝒩, fun _ _ ↦ hasCard_list⟩
  -- the clauses of the definition
  obtain ⟨F, hF, hFi⟩ : ∃ F : (ℕ × List ℕ) × List ℕ → Prop, Ar 𝒩 F ∧ ∀ j l f, F ((j, l), f) ↔
      ∀ p : ℕ, p ∈ f ↔ p < Num.P j ∧ ∀ d : ℕ, d ∈ l → ∀ d' : ℕ, d' ∈ l →
        (R (j, d, p) ↔ R (j, d', p)) := by
    refine ⟨fun q ↦ ∀ p : ℕ, p ∈ q.2 ↔ p < Num.P q.1.1 ∧ ∀ d : ℕ, d ∈ q.1.2 → ∀ d' : ℕ,
      d' ∈ q.1.2 → (R (q.1.1, d, p) ↔ R (q.1.1, d', p)), ?_, fun _ _ _ ↦ Iff.rfl⟩
    simp only [iff_def]
    arith h𝒩 [hR, hP]
  obtain ⟨A, hA, hAi⟩ : ∃ A : ((ℕ × List ℕ) × List ℕ) × ℕ → Prop, Ar 𝒩 A ∧ ∀ j l f c,
      A (((j, l), f), c) ↔ ∀ (s t : List ℕ) (c₁ c₂ : ℕ), (∀ p : ℕ, p ∈ s → p < Num.P j ∧ ¬ p ∈ f) →
        K (s, c₁) → c₁ ≤ j → S' ((j, l), s, t, c₂) → c ≤ 2 * 2 ^ c₁ * c₂ := by
    refine ⟨fun q ↦ ∀ (s t : List ℕ) (c₁ c₂ : ℕ), (∀ p : ℕ, p ∈ s → p < Num.P q.1.1.1 ∧
      ¬ p ∈ q.1.2) → K (s, c₁) → c₁ ≤ q.1.1.1 → S' ((q.1.1.1, q.1.1.2), s, t, c₂) →
        q.2 ≤ 2 * 2 ^ c₁ * c₂, ?_, fun _ _ _ _ ↦ Iff.rfl⟩
    arith h𝒩 [hS', hK, hP, Primrec.nat_mul, primrec_pow₂]
  obtain ⟨B, hB, hBi⟩ : ∃ B : ((ℕ × ℕ × List ℕ) × List ℕ) × ℕ → Prop, Ar 𝒩 B ∧ ∀ j n l f c,
      B (((j, n, l), f), c) ↔ ∀ d : ℕ, d ∈ l → ∀ (t : List ℕ) (c₂ : ℕ),
        (∀ p : ℕ, p ∈ f → (R (j, d, p) ↔ p ∈ t)) → S (j, f, t, c₂) →
          c₂ ≤ Num.C j ^ (2 * (j - n)) * c := by
    refine ⟨fun q ↦ ∀ d : ℕ, d ∈ q.1.1.2.2 → ∀ (t : List ℕ) (c₂ : ℕ), (∀ p : ℕ, p ∈ q.1.2 →
      (R (q.1.1.1, d, p) ↔ p ∈ t)) → S (q.1.1.1, q.1.2, t, c₂) →
        c₂ ≤ Num.C q.1.1.1 ^ (2 * (q.1.1.1 - q.1.1.2.1)) * q.2, ?_, fun _ _ _ _ _ ↦ Iff.rfl⟩
    simp only [iff_def]
    arith h𝒩 [hR, hS, hC, Primrec.nat_mul, primrec_pow₂]
  have : Ar 𝒩 fun q : ℕ × ℕ × List ℕ ↦ (∀ d : ℕ, d ∈ q.2.2 → d < labels q.1) ∧
      (∃ d : ℕ, d ∈ q.2.2) ∧ q.2.1 ≤ q.1 ∧ ∃ f : List ℕ, F ((q.1, q.2.2), f) ∧
      (∃ c : ℕ, K (f, c) ∧ c ≤ (q.1 - q.2.1) * Num.C q.1) ∧ ∃ c : ℕ, K (q.2.2, c) ∧
        A (((q.1, q.2.2), f), c) ∧ B ((q, f), c) := by
    arith h𝒩 [hF, hA, hB, hK, hN, hC, Primrec.nat_mul]
  refine this.of_iff fun ⟨j, n, l⟩ ↦ ?_
  simp only [hFi, hAi, hBi, hSi, hSi', hKi, ← hRi]
  have hfix {f : List ℕ} (hf : ∀ p : ℕ, p ∈ f ↔ p < Num.P j ∧ ∀ d : ℕ, d ∈ l → ∀ d' : ℕ,
      d' ∈ l → (r j d p ↔ r j d' p)) : fixed (Num.P j) (r j) l.toFinset = f.toFinset :=
    Finset.ext fun p ↦ by simp [mem_fixed, hf]
  constructor
  · rintro ⟨h1, ⟨d, hd⟩, h3, f, hf, ⟨_, rfl, h4⟩, _, rfl, h5, h6⟩
    rw [← hfix hf] at h4
    refine ⟨fun d hd ↦ Finset.mem_range.mpr (h1 d (List.mem_toFinset.mp hd)),
      ⟨d, List.mem_toFinset.mpr hd⟩, h3, fun s hs hsd hsc σ ↦ ?_, h4, fun d hd ↦ ?_⟩
    · obtain ⟨s, rfl⟩ := exists_eq_toFinset s
      obtain ⟨t, ht⟩ := exists_list s.toFinset σ
      rw [sel_congr ht]
      refine h5 s t _ _ (fun p hp ↦ ?_) rfl hsc rfl
      have hp := List.mem_toFinset.mpr hp
      refine ⟨Finset.mem_range.mp (hs hp), fun hpf ↦ Finset.disjoint_left.mp hsd hp ?_⟩
      rw [hfix hf]
      exact List.mem_toFinset.mpr hpf
    · obtain ⟨t, ht⟩ := exists_list f.toFinset (r j d)
      rw [hfix hf, sel_congr ht]
      exact h6 d (List.mem_toFinset.mp hd) t _ (fun p hp ↦ ht p (List.mem_toFinset.mpr hp)) rfl
  · rintro ⟨h1, ⟨d, hd⟩, h3, h4, h5, h6⟩
    obtain ⟨f, hf⟩ := exists_eq_toFinset (fixed (Num.P j) (r j) l.toFinset)
    have hf' (p : ℕ) : p ∈ f ↔ p < Num.P j ∧ ∀ d : ℕ, d ∈ l → ∀ d' : ℕ, d' ∈ l →
        (r j d p ↔ r j d' p) := by
      rw [← List.mem_toFinset, hf, mem_fixed]
      simp
    refine ⟨fun d hd ↦ Finset.mem_range.mp (h1 (List.mem_toFinset.mpr hd)),
      ⟨d, List.mem_toFinset.mp hd⟩, h3, f, hf', ⟨_, rfl, hf ▸ h5⟩, _, rfl,
      fun s t _ _ hs hc hcj h' ↦ ?_, fun d hd t _ ht h' ↦ ?_⟩
    · subst hc h'
      refine h4 _ (fun p hp ↦ Finset.mem_range.mpr (hs p (List.mem_toFinset.mp hp)).1) ?_ hcj _
      refine Finset.disjoint_left.mpr fun p hp hpf ↦ (hs p (List.mem_toFinset.mp hp)).2 ?_
      rwa [← hf, List.mem_toFinset] at hpf
    · subst h'
      have := h6 d (List.mem_toFinset.mpr hd)
      rwa [← hf, sel_congr (τ := fun p ↦ p ∈ t) fun p hp ↦ ht p (List.mem_toFinset.mp hp)] at this

/-- **Measured creatures in a transitive model.** The relation between labels and points, the
numbers of labels, and the relation of being a creature are given by sets in the model. -/
theorem exists_measured_mem (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ r : ℕ → ℕ → ℕ → Prop, (∀ j, Uniform (Num.P j) (labels j) (patt j) j (r j)) ∧
      Ar (reals M) (fun p : ℕ × ℕ × ℕ ↦ r p.1 p.2.1 p.2.2) ∧ (∃ ν, Width M labels ν) ∧
      (∃ ρ ∈ M, ∀ j d a : ℕ, ZFSet.pair (zfNat.{u} j) (ZFSet.pair (zfNat d) (zfNat a)) ∈ ρ ↔
        r j d a) ∧
      ∃ β ∈ M, ∀ (j n : ℕ) (O : ZFSet.{u}), ZFSet.pair (zfNat.{u} j) (ZFSet.pair (zfNat n) O) ∈ β ↔
        O ⊆ zfNat (labels j) ∧ ∃ F : Finset ℕ, (F : Set ℕ) = {d | zfNat d ∈ O} ∧
          Creature (Num.P j) (labels j) (r j) j (Num.C j) n F := by
  have h𝒩 := arithClosed_reals (V := M)
  obtain ⟨r, hU, hr⟩ := exists_ar_uniform h𝒩
  refine ⟨r, hU, hr, exists_width_of_primrec primrec_labels, exists_rel hr, ?_⟩
  obtain ⟨β, hβ, h⟩ := exists_finRel (M := M) (R := fun j n S ↦ ∃ F : Finset ℕ, (F : Set ℕ) = S ∧
      Creature (Num.P j) (labels j) (r j) j (Num.C j) n F)
    (fun ⟨F, h1, _⟩ ↦ h1 ▸ F.finite_toSet) ((ar_creature h𝒩 hr).of_iff fun ⟨j, n, l⟩ ↦ by
      constructor
      · exact fun h ↦ ⟨l.toFinset, by ext; simp, h⟩
      · rintro ⟨F, h1, h2⟩
        rwa [show F = l.toFinset from Finset.ext fun d ↦ by
          rw [List.mem_toFinset, ← Finset.mem_coe, h1]; rfl] at h2)
  refine ⟨β, hβ, fun j n O ↦ (h j n O).trans (and_congr_left fun ⟨F, hF, hc⟩ ↦ ?_)⟩
  constructor
  · intro hO z hz
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp (hO hz)
    have : d ∈ (F : Set ℕ) := hF ▸ hz
    exact zfNat_mem_iff.mpr (Finset.mem_range.mp (hc.sub this))
  · exact fun hO z hz ↦ isOrdinal_omega.isTransitive.mem_trans (hO hz) (zfNat_mem_omega _)

end TopologyByExample.Forcing.MeasuredQSet
