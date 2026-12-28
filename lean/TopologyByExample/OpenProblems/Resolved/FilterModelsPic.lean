/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterModelsSub

/-!
# Properness of the forcing with big families and promises

Let `h` be an isomorphism of countable elementary submodels which fixes the forcing. It fixes the
pairs of the first submodel and moves only the promises. The skeleton construction is applied to
the pairs of the first submodel, with the unions of the promises and their images. Below the
resulting condition each dense set of the first submodel is met by a condition which lies in the
generic filter together with its image. This is the isomorphism condition, and it implies
properness.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing Forcing.FilterMiller Forcing.TransitiveModel Forcing.PPointLimit
  Forcing.ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K K₁ K₂ h E 𝒜 ℬ 𝒞 x y : ZFSet.{u}}
  {p q d r : Pre} {o s t : Finset ℕ}

/-! ### Facts about the order -/

/-- The conditions below a given one. -/
theorem le_code'_iff : (poset V).Le x (code' p 𝒜) ↔ ∃ q ℬ, x = code' q ℬ ∧ Full V q ℬ ∧
    Full V p 𝒜 ∧ Stronger V q ℬ p 𝒜 := by
  constructor
  · intro h
    obtain ⟨q, ℬ, rfl, -⟩ := mem_P.mp h.mem_left
    exact ⟨q, ℬ, rfl, le_iff.mp h⟩
  · rintro ⟨q, ℬ, rfl, h⟩
    exact le_iff.mpr h

/-- Joining the promise of a stronger condition with the promise of a weaker one. -/
theorem Full.combine (hq : Full V q ℬ) (hp : Full V p 𝒜) (h : Stronger V q ℬ p 𝒜) :
    Full V q (ℬ ∪ 𝒜) :=
  ⟨hq.good.combine hp.good.rows h.keep, hq.cond⟩

/-- The part above a node of a condition is a condition. -/
theorem Full.above (hp : Full V p 𝒜) (ht : t ∈ p.S) : Full V (above t p) 𝒜 :=
  let ⟨_, ho⟩ := hp.cond
  ⟨hp.good.above t, t, ho.above ht⟩

/-- Membership in the forcing for the pairs of a definable function is definable. -/
theorem defTerm_code' {P : (ℕ → ZFSet.{u}) → Pre} {A : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hP : PTerm V P) (hA : DefTerm V A) : DefTerm V fun ρ ↦ code' (P ρ) (A ρ) :=
  .pair (.cd hP) (.pair (.const con_mem) hA)

/-! ### Choosing extensions in a submodel -/

/-- The conditions of the submodel reflect extensions with a given stem into a given set. -/
theorem exists_into (hm : Model V θ K) (hP : (poset V).P ∈ K) (hL : (poset V).le ∈ K)
    (hc : con.{u} ∈ K) (hE : E ∈ K) (hp : cd p ∈ K) (hA : 𝒜 ∈ K)
    (hex : ∃ d ℬ, Full V d ℬ ∧ (∃ x ∈ E, (poset V).Le (code' d ℬ) x) ∧ 𝒜 ⊆ ℬ ∧ t ∈ d.S ∧
      Below' d (above t p)) :
    ∃ d ℬ, code' d ℬ ∈ K ∧ Full V d ℬ ∧ (∃ x ∈ E, (poset V).Le (code' d ℬ) x) ∧ 𝒜 ⊆ ℬ ∧
      Cond d t ∧ Below' d (above t p) := by
  have ha := cd_above hm hc hp t
  let W (b : ZFSet.{u}) : Prop := (∃ x ∈ E, ZFSet.pair b x ∈ (poset V).le) ∧
    ∃ b₁ u, b = ZFSet.pair b₁ u ∧ ∃ c 𝒜₁, u = ZFSet.pair c 𝒜₁ ∧ 𝒜 ⊆ 𝒜₁ ∧
      RefineOn prm b₁ (cd (above t p)) ∧ snoc tag (en t) ∈ b₁ ∧
        ∀ s ∈ prm 2, snoc tag s ∈ b₁ → snoc tag s ∈ cd (above t p)
  have hW (d : Pre) (ℬ : ZFSet.{u}) : W (code' d ℬ) ↔
      (∃ x ∈ E, (poset V).Le (code' d ℬ) x) ∧ 𝒜 ⊆ ℬ ∧ t ∈ d.S ∧ Below' d (above t p) := by
    refine and_congr Iff.rfl ?_
    constructor
    · rintro ⟨b₁, u, h1, c, 𝒜₁, rfl, h2, h3, h4, h5⟩
      obtain ⟨rfl, h1'⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp h1'
      rw [refineOn_iff, dp_cd, dp_cd] at h3
      refine ⟨h2, snoc_tag_mem_cd.mp h4, h3, fun s hs ↦ ?_⟩
      exact snoc_tag_mem_cd.mp (h5 _ (en_mem_omega s) (snoc_tag_mem_cd.mpr hs))
    · rintro ⟨h1, h2, h3⟩
      refine ⟨_, _, rfl, _, _, rfl, h1, ?_, snoc_tag_mem_cd.mpr h2, fun s hs h ↦ ?_⟩
      · rw [refineOn_iff, dp_cd, dp_cd]
        exact h3.refine
      · obtain ⟨s, rfl⟩ : ∃ s' : Finset ℕ, s = en s' := ⟨_, (en_de hs).symm⟩
        exact snoc_tag_mem_cd.mpr (h3.sub (snoc_tag_mem_cd.mp h))
  have hR : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      RefineOn (fun n ↦ if n = 0 then ρ 11 else if n = 2 then ρ 12 else ρ 13) (ρ 3) (ρ 8) :=
    (refineOn_pure (fun n ↦ if n = 0 then 11 else if n = 2 then 12 else 13) 3 8).of_iff fun ρ ↦ by
      apply iff_of_eq
      congr 1
      funext n
      split_ifs <;> rfl
  obtain ⟨b, hbK, hb, hbW⟩ := hm.witness hP (P := W)
    (R := fun ρ ↦ (∃ x ∈ ρ 1, ZFSet.pair (ρ 0) x ∈ ρ 2) ∧
      ∃ b₁ u, ρ 0 = ZFSet.pair b₁ u ∧ ∃ c 𝒜₁, u = ZFSet.pair c 𝒜₁ ∧ ρ 3 ⊆ 𝒜₁ ∧
        RefineOn (fun n ↦ if n = 0 then ρ 7 else if n = 2 then ρ 8 else ρ 9) b₁ (ρ 4) ∧
          snoc (ρ 5) (ρ 6) ∈ b₁ ∧ ∀ s ∈ ρ 8, snoc (ρ 5) s ∈ b₁ → snoc (ρ 5) s ∈ ρ 4)
    ((PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)).and (.bex_pair 0 (.bex_pair 0
      ((PureDelta0.subset 7 0).and (hR.and
        ((PureDelta0.snoc_mem 3 9 10).and (.ball 12 ((PureDelta0.snoc_mem 4 10 0).imp
          (PureDelta0.snoc_mem 9 10 0)))))))))
    [E, (poset V).le, 𝒜, cd (above t p), tag, en t, ∅, ZFSet.omega, prm 7] (by
      have h0 := prm_sub hm hc 0
      have h1 := prm_sub hm hc 1
      have h2 := prm_sub hm hc 2
      have h3 := en_sub hm hc t
      have h4 := prm_sub hm hc 7
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
      exacts [hE, hL, hA, ha, h1, h3, h0, h2, h4]) (fun _ _ ↦ Iff.rfl) (by
      obtain ⟨d, ℬ, hd, h⟩ := hex
      exact ⟨_, code'_mem_P.mpr hd, (hW d ℬ).mpr h⟩)
  obtain ⟨d, ℬ, rfl, hd⟩ := mem_P.mp hb
  obtain ⟨h1, h2, h3, h4⟩ := (hW d ℬ).mp hbW
  obtain ⟨o, ho⟩ := id hd.cond
  obtain rfl : o = t := (ho.ext t h3).antisymm (h4.sub ho.stem).2
  exact ⟨d, ℬ, hbK, hd, h1, h2, ho, h4⟩

/-! ### The isomorphism condition -/

/-- The family `𝒞` is the union of `𝒜` and its image. -/
def Twin (h 𝒜 𝒞 : ZFSet.{u}) : Prop := ∃ 𝒜', ZFSet.pair 𝒜 𝒜' ∈ h ∧ 𝒞 = 𝒜 ∪ 𝒜'

/-- Being the union with the image is definable. -/
theorem definable_twin (hh : h ∈ V) : Definable2 V (Twin h) := by
  have h1 : Definable2 V fun x y ↦
      ∃ a ∈ V, ZFSet.pair x a ∈ h ∧ ∀ z ∈ V, z ∈ y ↔ z ∈ x ∨ z ∈ a := by
    zfdef
  refine h1.of_iff fun ρ hρ ↦ ⟨fun ⟨a, ha, h2, h3⟩ ↦ ⟨a, h2, ZFSet.ext fun z ↦ ?_⟩,
    fun ⟨a, h2, h3⟩ ↦ ⟨a, trans (trans (trans hh h2) (ZFSet.mem_pair.mpr (.inr rfl)))
      (ZFSet.mem_pair.mpr (.inr rfl)), h2, fun z _ ↦ ?_⟩⟩
  · rw [ZFSet.mem_union]
    exact ⟨fun h ↦ (h3 z (trans (hρ 1) h)).mp h, fun h ↦ (h3 z (h.elim (trans (hρ 0))
      (trans ha))).mpr h⟩
  · rw [h3, ZFSet.mem_union]

section
variable (H : IsoPair V θ K₁ K₂ h)
include H

/-- The union with the image, for members of the submodel. -/
theorem twin_iff : Twin h 𝒜 𝒞 ↔ 𝒜 ∈ K₁ ∧ 𝒞 = 𝒜 ∪ apply h 𝒜 := by
  constructor
  · rintro ⟨a, h1, rfl⟩
    obtain ⟨h2, rfl⟩ := H.pair_mem_iff.mp h1
    exact ⟨h2, rfl⟩
  · rintro ⟨h1, rfl⟩
    exact ⟨_, H.pair_mem h1, rfl⟩

/-- The isomorphism preserves inclusions. -/
theorem map_subset (hA : 𝒜 ∈ K₁) (hB : ℬ ∈ K₁) (hs : 𝒜 ⊆ ℬ) : apply h 𝒜 ⊆ apply h ℬ :=
  (H.transfer_list (PureDelta0.subset 0 1) [𝒜, ℬ] (by simp [hA, hB]) hA).mp hs

/-- The parts of a condition of the submodel. -/
theorem parts_sub (hK : code' p 𝒜 ∈ K₁) : cd p ∈ K₁ ∧ con.{u} ∈ K₁ ∧ 𝒜 ∈ K₁ := by
  obtain ⟨h1, h2⟩ := H.model₁.unpair hK
  exact ⟨h1, H.model₁.unpair h2⟩

/-- The isomorphism moves only the promise of a condition. -/
theorem map_code (hP : (poset V).P ∈ K₁) (hhP : apply h (poset V).P = (poset V).P)
    (hK : code' p 𝒜 ∈ K₁) (hp : Full V p 𝒜) :
    apply h (code' p 𝒜) = code' p (apply h 𝒜) ∧ Full V p (apply h 𝒜) := by
  obtain ⟨h1, h2, h3⟩ := parts_sub H hK
  have he : apply h (code' p 𝒜) = code' p (apply h 𝒜) := by
    rw [code', H.map_pair h1 (H.model₁.pair h2 h3), H.map_pair h2 h3,
      H.fix h1 (cd_hered hp.good.real), H.fix h2 con_hered]
    rfl
  refine ⟨he, code'_mem_P.mp ?_⟩
  rw [← he, ← hhP]
  exact (H.mem_iff hK hP).mp (code'_mem_P.mpr hp)

/-- The isomorphism preserves the order. -/
theorem map_le (hL : (poset V).le ∈ K₁) (hhL : apply h (poset V).le = (poset V).le)
    (hx : x ∈ K₁) (hy : y ∈ K₁) (hle : (poset V).Le x y) :
    (poset V).Le (apply h x) (apply h y) := by
  have := (H.mem_iff (H.model₁.pair hx hy) hL).mp hle
  rwa [H.map_pair hx hy, hhL] at this

/-- **The fusion.** Below each condition of the submodel there is a condition below which each
dense set of the submodel is met by a condition of the submodel together with its image. -/
theorem exists_master (hP : (poset V).P ∈ K₁) (hL : (poset V).le ∈ K₁)
    (hhP : apply h (poset V).P = (poset V).P) (hhL : apply h (poset V).le = (poset V).le)
    (hp : Full V p 𝒜) (hpK : code' p 𝒜 ∈ K₁) :
    ∃ q ℬ, Full V q ℬ ∧ Stronger V q ℬ p 𝒜 ∧ ∀ E ∈ K₁, E ⊆ (poset V).P → (poset V).IsDense E →
      ∀ v, (poset V).Le v (code' q ℬ) → ∃ x ∈ E, x ∈ K₁ ∧ ∃ s, (poset V).Le s v ∧
        (poset V).Le s x ∧ (poset V).Le s (apply h x) := by
  have hm := H.model₁
  have hKV := H.left.1
  have hhV := H.map_mem
  have hPV := (poset V).P_mem
  have hle := definable_le (poset V)
  have hTw := definable_twin hhV
  obtain ⟨hpK', hc, hA⟩ := parts_sub H hpK
  obtain ⟨o, hpo⟩ := id hp.cond
  obtain ⟨e, he, hen⟩ := hasSurjectionIn_of_hasInjectionIn hKV omega_mem hpK H.left.2.1
  let Dense (E : ZFSet.{u}) : Prop := E ⊆ (poset V).P ∧ ∀ x ∈ (poset V).P, ∃ y ∈ E,
    (poset V).Le y x
  let D (j : ℕ) (d : Pre) (ℬ : ZFSet.{u}) : Prop := ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ E ∈ K₁,
    de ℕ n + 1 = j → ZFSet.pair n E ∈ e → Dense E → ∃ x ∈ E, (poset V).Le (code' d ℬ) x
  let R (j : ℕ) (d : Pre) (𝒞 : ZFSet.{u}) : Prop := ∃ ℬ ∈ V, (code' d ℬ ∈ K₁ ∧
    code' d ℬ ∈ (poset V).P) ∧ Twin h ℬ 𝒞 ∧ D j d ℬ
  let 𝒳 (p : Pre) (𝒞 : ZFSet.{u}) : Prop := cd p ∈ K₁ ∧ ∃ w ∈ V, ∃ ℬ ∈ V, (code' (dp w) ℬ ∈ K₁ ∧
    code' (dp w) ℬ ∈ (poset V).P) ∧ Twin h ℬ 𝒞
  have hD : DefinablePred V fun ρ ↦ D (de ℕ (ρ 0)) (dp (ρ 1)) (ρ 2) := by
    have h1 : DefTerm V (fun ρ ↦ code' (dp (ρ 4)) (ρ 5)) := defTerm_code' (.dp (.var 4)) (.var 5)
    have h2 : DefinablePred V (fun ρ ↦ de ℕ (ρ 1) + 1 = de ℕ (ρ 2)) := by rdef
    zfdef [hle, h1, h2]
  have hR : DefinablePred V fun ρ ↦ R (de ℕ (ρ 0)) (dp (ρ 1)) (ρ 2) := by
    have h1 : DefTerm V (fun ρ ↦ code' (dp (ρ 2)) (ρ 0)) := defTerm_code' (.dp (.var 2)) (.var 0)
    have h2 : DefinablePred V fun ρ ↦ D (de ℕ (ρ 1)) (dp (ρ 2)) (ρ 0) :=
      app_nat_pre hD (.ofDef (.var 1)) (.dp (.var 2)) (.var 0)
    zfdef [hTw, h1, h2]
  have h𝒳 : DefinablePred V fun ρ ↦ 𝒳 (dp (ρ 0)) (ρ 1) := by
    have h1 : DefTerm V (fun ρ ↦ code' (dp (ρ 1)) (ρ 0)) := defTerm_code' (.dp (.var 1)) (.var 0)
    have h2 : DefTerm V (fun ρ ↦ cd (dp (ρ 0))) := .cd (.dp (.var 0))
    zfdef [hTw, h1, h2]
  -- Each requirement is given by one member of the submodel.
  have huniq (j : ℕ) : ∃ E ∈ K₁, Dense E ∧ ∀ d ℬ, Full V d ℬ → (D j d ℬ ↔ ∃ x ∈ E,
      (poset V).Le (code' d ℬ) x) := by
    by_cases h : ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ∃ E ∈ K₁, de ℕ n + 1 = j ∧
        ZFSet.pair n E ∈ e ∧ Dense E
    · obtain ⟨n, hn, E, hE, hnj, hnE, hEd⟩ := h
      refine ⟨E, hE, hEd, fun d ℬ _ ↦ ⟨fun h ↦ h n hn E hE hnj hnE hEd, ?_⟩⟩
      intro h n' hn' E' hE' hj' hnE' _
      have hnn : n' = n := by
        rw [← en_de (α := ℕ) hn, ← en_de (α := ℕ) hn', show de ℕ n' = de ℕ n by omega]
      subst hnn
      rwa [(isFunction_of_isFunc hen.1).2 _ _ _ hnE' hnE]
    · push Not at h
      refine ⟨_, hP, ⟨fun _ h ↦ h, fun x hx ↦ ⟨x, hx, .refl hx⟩⟩, fun d ℬ hd ↦
        ⟨fun _ ↦ ⟨_, code'_mem_P.mpr hd, .refl (code'_mem_P.mpr hd)⟩, fun _ n hn E hE h1 h2 h3 ↦
          (h n hn E hE h1 h2 h3).elim⟩⟩
  have htwin {d : Pre} {ℬ : ZFSet.{u}} (hK : code' d ℬ ∈ K₁) (hd : Full V d ℬ) :
      Good V d (ℬ ∪ apply h ℬ) :=
    good_twin H hc (parts_sub H hK).1 (parts_sub H hK).2.2 hd.good
      (map_code H hP hhP hK hd).2.good.rows
  have hpX : 𝒳 p (𝒜 ∪ apply h 𝒜) := by
    refine ⟨hpK', cd p, hp.good.real.cd, 𝒜, hp.good.rows.mem, ?_, (twin_iff H).mpr ⟨hA, rfl⟩⟩
    rw [dp_cd]
    exact ⟨hpK, code'_mem_P.mpr hp⟩
  obtain ⟨q, ℰ, hq, hqo, hqp, hs, hqs⟩ := AlmostDisjointness.exists_skeleton (𝒳 := 𝒳) h𝒳
    (R := R) (D := D) hR hD (fun p 𝒞 t _ hX ↦ ⟨cd_remove hm hc hX.1 t, hX.2⟩)
    (fun p d 𝒞 ℬ j t _ hX _ ⟨ℬ', hBV, ⟨h1, h2⟩, h3, _⟩ _ ↦ by
      refine ⟨cd_join hm hc hX.1 (parts_sub H h1).1 t, cd d, trans hKV (parts_sub H h1).1, ℬ', hBV,
        ?_, h3⟩
      rw [dp_cd]
      exact ⟨h1, h2⟩)
    (fun p 𝒞 t j _ ⟨hpK, w, _, ℬ, _, ⟨h1, _⟩, h3⟩ ⟨d, 𝒟, hd, hDd, hCD, hdt, hle⟩ ↦ by
      obtain ⟨hBK, rfl⟩ := (twin_iff H).mp h3
      obtain ⟨E, hE, -, hi⟩ := huniq j
      obtain ⟨d₁, ℬ₁, h4, h5, h6, h7, h8, h9⟩ := exists_into hm hP hL hc hE hpK hBK
        ⟨d, 𝒟, ⟨hd, t, hdt⟩, (hi d 𝒟 ⟨hd, t, hdt⟩).mp hDd,
          fun _ h ↦ hCD (ZFSet.mem_union.mpr (.inl h)), hdt.stem, hle⟩
      have h10 := (parts_sub H h4).2.2
      refine ⟨d₁, _, htwin h4 h5, ⟨ℬ₁, h5.good.rows.mem, ⟨h4, code'_mem_P.mpr h5⟩,
        (twin_iff H).mpr ⟨h10, rfl⟩, (hi d₁ ℬ₁ h5).mpr h6⟩, fun a ha ↦ ?_, h8, h9⟩
      exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp ha).imp (fun h ↦ h7 h)
        fun h ↦ map_subset H hBK h10 h7 h))
    (fun j d ℬ t hd hDd hdt ↦ by
      obtain ⟨E, hE, -, hi⟩ := huniq j
      have hF : Full V d ℬ := ⟨hd, t, hdt⟩
      obtain ⟨x, hx, hle⟩ := (hi d ℬ hF).mp hDd
      exact (hi _ ℬ (hF.above hdt.stem)).mpr ⟨x, hx, (le_iff.mpr ⟨hF.above hdt.stem, hF,
        stronger_of_subset (above_le t d) fun _ h ↦ h⟩).trans hle⟩)
    (htwin hpK hp) hpX hpo fun q ℬ s j hq _ hqs _ ↦ by
      obtain ⟨E, hE, hEd, hi⟩ := huniq j
      have hF : Full V q ℬ := ⟨hq, s, hqs⟩
      obtain ⟨y, hy, hyq⟩ := hEd.2 _ (code'_mem_P.mpr hF)
      obtain ⟨d, 𝒟, rfl, hd, -, hst⟩ := le_code'_iff.mp hyq
      have hJ := hd.combine hF hst
      obtain ⟨t, ht⟩ := id hd.cond
      exact ⟨d, _, t, hJ.good, (hi d _ hJ).mpr ⟨_, hy, le_iff.mpr ⟨hJ, hd, stronger_of_subset
        (.refl d) fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩⟩,
          fun _ h ↦ ZFSet.mem_union.mpr (.inr h), ht, hst.below⟩
  have hqF : Full V q ℰ := ⟨hq, o, hqo⟩
  refine ⟨q, ℰ, hqF, stronger_of_subset hqp fun _ h ↦ hs (ZFSet.mem_union.mpr (.inl h)),
    fun E hE hEP hEd v hv ↦ ?_⟩
  obtain ⟨r, ℱ, rfl, hr, -, hrq⟩ := le_code'_iff.mp hv
  obtain ⟨u, hru⟩ := id hr.cond
  obtain ⟨n, hn, hnE⟩ := hen.2 E hE
  obtain ⟨t, ht, s, -, -, -, d, -, ⟨𝒞, hRd, hCE⟩, -, -, hle'⟩ :=
    exists_compat (N := K₁) (D := fun j d ↦ ∃ 𝒞, R j d 𝒞 ∧ 𝒞 ⊆ ℰ) (fun s hs hso ↦ by
      obtain ⟨d, 𝒞, -, h1, h2, h3, h4⟩ := hqs s hs hso
      obtain ⟨ℬ, -, ⟨h5, -⟩, -⟩ := id h1
      exact ⟨d, (parts_sub H h5).1, ⟨𝒞, h1, h2⟩, h3, h4⟩) hqo hru hrq.below (Nat.succ_pos (de ℕ n))
  obtain ⟨ℬ, -, ⟨hbK, hb⟩, hT, hDd⟩ := hRd
  obtain ⟨-, rfl⟩ := (twin_iff H).mp hT
  have hb := code'_mem_P.mp hb
  obtain ⟨y, hy, hdy⟩ := hDd n hn E hE rfl hnE ⟨hEP, fun x hx ↦ hEd x hx⟩
  obtain ⟨y, hyK, hy'⟩ := hm.pick (hm.section_mem hE hL hbK) ⟨y, ZFSet.mem_sep.mpr ⟨hy, hdy⟩⟩
  obtain ⟨hy, hdy⟩ := ZFSet.mem_sep.mp hy'
  have hJ := (hr.combine hqF hrq).above ht
  have hmap := map_code H hP hhP hbK hb
  refine ⟨y, hy, hyK, code' (above t r) (ℱ ∪ ℰ), le_iff.mpr ⟨hJ, hr, stronger_of_subset
    (above_le t r) fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩, ?_, ?_⟩
  · refine .trans (le_iff.mpr ⟨hJ, hb, stronger_of_subset hle' fun _ h ↦ ?_⟩) hdy
    exact ZFSet.mem_union.mpr (.inr (hCE (ZFSet.mem_union.mpr (.inl h))))
  · refine .trans ?_ (map_le H hL hhL hbK hyK hdy)
    rw [hmap.1]
    refine le_iff.mpr ⟨hJ, hmap.2, stronger_of_subset hle' fun _ h ↦ ?_⟩
    exact ZFSet.mem_union.mpr (.inr (hCE (ZFSet.mem_union.mpr (.inr h))))

end

/-- **The isomorphism condition** for the forcing. -/
theorem poset_isPicIn : IsPicIn V (poset V) := by
  intro θ K₁ K₂ h H _ hP hL hhP hhL x hx hxK
  obtain ⟨p, 𝒜, rfl, hp⟩ := mem_P.mp hx
  obtain ⟨q, ℬ, hq, hqp, key⟩ := exists_master H hP hL hhP hhL hp hxK
  have hle : (poset V).Le (code' q ℬ) (code' p 𝒜) := le_iff.mpr ⟨hq, hp, hqp⟩
  refine ⟨code' q ℬ, hle, ⟨hle.mem_left, fun E hE hEP hEd v hv ↦ ?_⟩, fun a ha haP v hvq hva ↦ ?_⟩
  · obtain ⟨x, hx, hxK, s, hsv, hsx, -⟩ := key E hE hEP hEd v hv
    exact ⟨x, ZFSet.mem_inter.mpr ⟨hx, hxK⟩, s, hsv.mem_left, hsv, hsx⟩
  · obtain ⟨c, 𝒞, rfl, hc⟩ := mem_P.mp haP
    obtain ⟨hmap, hc'⟩ := map_code H hP hhP ha hc
    obtain ⟨r, ℰ, rfl, hr, -, hrc⟩ := le_code'_iff.mp hva
    rw [hmap]
    refine le_iff.mpr ⟨hr, hc', hrc.below, fun Y hY hYr hw ↦ ?_⟩
    by_contra hn
    -- A finite union of sets of the image contains almost all of `Y`.
    unfold Wide at hn
    push Not at hn
    obtain ⟨F, hF, hf, hn⟩ := hn
    have hne : ∀ z ∈ Y, z.Nonempty := fun z hz ↦ by
      obtain ⟨y, hy, hyz⟩ := hYr z hz
      exact (hr.good.nonempty y hy).mono hyz
    let Y' := inside Y (⋃₀ F)
    have hY' : Real V Y' := by
      have h1 : Real V (⋃₀ F)ᶜ := real_compl_sUnion hf fun A hA ↦ hc'.good.rows.real (hF hA)
      have h2 : Y' = {z ∈ Y | ∀ a ∈ z, a ∉ (⋃₀ F)ᶜ} := by
        ext z
        simp [Y', inside]
      rw [h2]
      refine STerm.real (T := {z ∈ Y | ∀ a ∈ z, a ∉ (⋃₀ F)ᶜ}) ?_
      rdef
    have hYw : Wide (fam ℰ) Y' := hw.inside_of_not hne hn
    have hYr' : Refine Y' r.Z := (Refine.of_subset (Set.sep_subset _ _)).trans hYr
    have hB : Full V ⟨Y', r.S⟩ ℰ := by
      obtain ⟨o, ho⟩ := hr.cond
      refine ⟨⟨⟨hY', hr.good.real.S⟩, hr.good.rows, hYw, fun z hz ↦ hne z hz.1⟩, o, hYw.big,
        ho.stem, ho.ext, fun s hs z hz hsz ↦ ?_⟩
      obtain ⟨y, hy, hyz⟩ := hYr' z hz
      obtain ⟨x, hx, h0, h1⟩ := ho.step s hs y hy (hsz.mono hyz)
      exact ⟨x, hx.trans hyz, h0, h1⟩
    have hBr : (poset V).Le (code' ⟨Y', r.S⟩ ℰ) (code' r ℰ) :=
      le_iff.mpr ⟨hB, hr, stronger_of_subset ⟨hYr', fun _ h ↦ h⟩ fun _ h ↦ h⟩
    let Q := poset V
    let D := ZFSet.sep (fun b ↦ ZFSet.pair b (code' c 𝒞) ∈ Q.le ∨
      ∀ x ∈ Q.P, ZFSet.pair x b ∈ Q.le → ZFSet.pair x (code' c 𝒞) ∉ Q.le) Q.P
    have hD : D ∈ K₁ := by
      refine H.model₁.sep hP
        ((PureDelta0.pair_mem 0 1 2).or (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 1 3).imp
          (PureDelta0.pair_mem 0 2 3).not))) [code' c 𝒞, Q.le, Q.P] ?_ fun _ _ ↦ Iff.rfl
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl) <;> assumption
    obtain ⟨b, hbD, hbK, s, hs1, hs2, hs3⟩ := key D hD ZFSet.sep_subset (fun b hb ↦ by
      by_cases he : ∃ x ∈ Q.P, Q.Le x b ∧ Q.Le x (code' c 𝒞)
      · obtain ⟨x, hx, hxb, hxa⟩ := he
        exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, .inl hxa⟩, hxb⟩
      · exact ⟨b, ZFSet.mem_sep.mpr ⟨hb, .inr fun x hx h₁ h₂ ↦ he ⟨x, hx, h₁, h₂⟩⟩, .refl hb⟩) _
      (hBr.trans hvq)
    have hs4 : (poset V).Le s (code' c (apply h 𝒞)) := by
      rcases (ZFSet.mem_sep.mp hbD).2 with hba | hba
      · exact hs3.trans (hmap ▸ map_le H hL hhL hbK ha hba)
      · exact (hba s hs1.mem_left hs2 (hs1.trans (hBr.trans hva))).elim
    obtain ⟨d, 𝒟, rfl, hd, -, hds⟩ := le_code'_iff.mp hs4
    obtain ⟨-, -, hds'⟩ := le_iff.mp hs1
    have h1 := (hds.keep d.Z hd.good.real.Z (.refl _) hd.good.wide F hF hf).big
    obtain ⟨z, hz, -⟩ := (hds.keep d.Z hd.good.real.Z (.refl _) hd.good.wide F hF hf) 1
      (fun _ ↦ 0) (fun _ ↦ Nat.one_pos) 0
    obtain ⟨y, hy, hyz⟩ := hds'.below.refine z hz.1
    obtain ⟨a, ha⟩ := hne y hy.1
    exact hz.2 a (hyz ha) (hy.2 a ha)

/-- The forcing with big families and promises is proper. -/
theorem poset_isProper : IsProperIn V (poset V) := poset_isPicIn.proper

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness
