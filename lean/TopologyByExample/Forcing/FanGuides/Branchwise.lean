/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Tables
import all TopologyByExample.Forcing.FanGuides.Fan
import all TopologyByExample.Forcing.FanGuides.FanStep
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Interpretations along all finite sequences

Let `D` be a table for a poset `Q₀` of a function on the finite sequences in `A`. We choose a
condition for each finite sequence, such that each condition decides the values at the initial
segments of its sequence in the same way as the conditions for these. So there is a function `e`
such that for each sequence some condition decides the initial part of the table as `e`. We may also
follow a given function `f` as long as this is possible.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B D L Q₀ f p₀ : ZFSet.{u}}

/-- The condition `r` decides `D` as `f` at the initial segments of `u`. -/
private def Agr (A B D L f p₀ r u : ZFSet.{u}) : Prop := ZFSet.pair r p₀ ∈ L ∧
  ∀ t ∈ finSeqs A, t ⊆ u → ∃ X ∈ B, ZFSet.pair t X ∈ f ∧ ZFSet.pair r (ZFSet.pair t X) ∈ D

/-- The choice at `t` after the choice `r'` at the predecessor of `t`. -/
private def Step (A B D L Q₀ f p₀ t r' r : ZFSet.{u}) : Prop := ZFSet.pair r p₀ ∈ L ∧
  (Agr A B D L f p₀ r t ∨ (¬ ∃ r₁ ∈ Q₀, Agr A B D L f p₀ r₁ t) ∧ ZFSet.pair r r' ∈ L ∧
    ∃ X ∈ B, ZFSet.pair r (ZFSet.pair t X) ∈ D)

/-- The set of functions from the finite sequences to `Q₀`. -/
private noncomputable def funcs (V : Set ZFSet.{u}) [TransitiveModel V] (A Q₀ : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ZFSet.IsFunc (finSeqs A) Q₀ x) (powersetIn V (ZFSet.prod (finSeqs A) Q₀))

private theorem funcs_mem (hS : finSeqs A ∈ V) (hQ : Q₀ ∈ V) : funcs V A Q₀ ∈ V := by
  have hSQ := prod_mem hS hQ
  have h : funcs V A Q₀ = ZFSet.sep (fun x ↦ ∀ t ∈ finSeqs A, ∃ r ∈ Q₀, ZFSet.pair t r ∈ x ∧
      ∀ r' ∈ Q₀, ZFSet.pair t r' ∈ x → r' = r) (powersetIn V (ZFSet.prod (finSeqs A) Q₀)) := by
    ext x
    unfold funcs
    rw [ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun hx ↦ ?_
    have hs := ((mem_powersetIn hSQ).mp hx).2
    constructor
    · intro h t ht
      obtain ⟨r, hr, h1⟩ := h.2 t ht
      exact ⟨r, (ZFSet.pair_mem_prod.mp (hs hr)).2, hr, fun r' _ h' ↦ h1 r' h'⟩
    · intro h
      refine ⟨hs, fun t ht ↦ ?_⟩
      obtain ⟨r, -, hr, h1⟩ := h t ht
      exact ⟨r, hr, fun r' h' ↦ h1 r' (ZFSet.pair_mem_prod.mp (hs h')).2 h'⟩
  rw [h]
  exact sep_mem_of_definable (by zfdef) (powersetIn_mem hSQ)

/-- **Interpretations along all finite sequences.** -/
theorem exists_branchwise (hS : finSeqs A ∈ V) (hB : B ∈ V) (hQ : Q₀ ∈ V) (hL : L ∈ V)
    (hD : D ∈ V) (hf : f ∈ V) (hp : p₀ ∈ Q₀) (hrefl : ∀ r ∈ Q₀, ZFSet.pair r r ∈ L)
    (htr : ∀ r ∈ Q₀, ∀ r' ∈ Q₀, ∀ r'' ∈ Q₀, ZFSet.pair r r' ∈ L → ZFSet.pair r' r'' ∈ L →
      ZFSet.pair r r'' ∈ L)
    (hdown : ∀ r ∈ Q₀, ∀ r' ∈ Q₀, ZFSet.pair r' r ∈ L → ∀ x, ZFSet.pair r x ∈ D →
      ZFSet.pair r' x ∈ D)
    (huniq : ∀ r t X X', ZFSet.pair r (ZFSet.pair t X) ∈ D → ZFSet.pair r (ZFSet.pair t X') ∈ D →
      X = X')
    (hdense : ∀ r ∈ Q₀, ∀ t ∈ finSeqs A, ∃ r' ∈ Q₀, ZFSet.pair r' r ∈ L ∧
      ∃ X ∈ B, ZFSet.pair r' (ZFSet.pair t X) ∈ D)
    (hfu : ∀ t X X', ZFSet.pair t X ∈ f → ZFSet.pair t X' ∈ f → X = X') :
    ∃ e ∈ V, (∀ t ∈ finSeqs A, ∃ X ∈ B, ZFSet.pair t X ∈ e ∧ ∀ X', ZFSet.pair t X' ∈ e → X' = X) ∧
      (∀ u ∈ finSeqs A, ∃ r ∈ Q₀, ZFSet.pair r p₀ ∈ L ∧ ∀ t ∈ finSeqs A, t ⊆ u → ∃ X ∈ B,
        ZFSet.pair t X ∈ e ∧ ZFSet.pair r (ZFSet.pair t X) ∈ D) ∧
      ∀ u ∈ finSeqs A, (∃ r ∈ Q₀, ZFSet.pair r p₀ ∈ L ∧ ∀ t ∈ finSeqs A, t ⊆ u → ∃ X ∈ B,
        ZFSet.pair t X ∈ f ∧ ZFSet.pair r (ZFSet.pair t X) ∈ D) → ∀ t ∈ finSeqs A, t ⊆ u →
          ∃ X ∈ B, ZFSet.pair t X ∈ e ∧ ZFSet.pair t X ∈ f := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hpV := trans hQ hp
  have hSQ := prod_mem hS hQ
  let 𝒜 := funcs V A Q₀
  have h𝒜 : 𝒜 ∈ V := funcs_mem hS hQ
  have h𝒜m {x : ZFSet.{u}} (hx : x ∈ V) (hf : ZFSet.IsFunc (finSeqs A) Q₀ x) : x ∈ 𝒜 :=
    ZFSet.mem_sep.mpr ⟨(mem_powersetIn hSQ).mpr ⟨hx, hf.1⟩, hf⟩
  -- One choice.
  have choice {t r' : ZFSet.{u}} (ht : t ∈ finSeqs A) (hr' : r' ∈ Q₀)
      (hle : ZFSet.pair r' p₀ ∈ L) : ∃ r ∈ Q₀, Step A B D L Q₀ f p₀ t r' r := by
    by_cases h : ∃ r₁ ∈ Q₀, Agr A B D L f p₀ r₁ t
    · obtain ⟨r, hr, h⟩ := h
      exact ⟨r, hr, h.1, .inl h⟩
    · obtain ⟨r, hr, h1, h2⟩ := hdense r' hr' t ht
      exact ⟨r, hr, htr r hr r' hr' p₀ hp h1 hle, .inr ⟨h, h1, h2⟩⟩
  have hempty : (∅ : ZFSet.{u}) ∈ finSeqs A := mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨r₀, hr₀, hstep₀⟩ := choice hempty hp (hrefl p₀ hp)
  -- The choices for one length are made at the same time.
  let R (k x y : ZFSet.{u}) : Prop := ∀ t ∈ finSeqs A, dom t = insert k k → ∀ r' ∈ Q₀,
    ZFSet.pair (restrict t k) r' ∈ x → ZFSet.pair r' p₀ ∈ L → ∃ r ∈ Q₀, ZFSet.pair t r ∈ y ∧
      Step A B D L Q₀ f p₀ t r' r
  have hR : Definable3 V R := by
    unfold R Step Agr
    zfdef
  have hconst : ZFSet.IsFunc (finSeqs A) Q₀ (ZFSet.prod (finSeqs A) {r₀}) := by
    refine ⟨fun z hz ↦ ?_, fun t ht ↦ ⟨r₀, ZFSet.pair_mem_prod.mpr
      ⟨ht, ZFSet.mem_singleton.mpr rfl⟩,
        fun r h ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h).2⟩⟩
    obtain ⟨t, ht, r, hr, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_singleton.mp hr ▸ hr₀⟩
  obtain ⟨g, hg, hgf, hg0, hgs⟩ := exists_sequence_of_definable h𝒜
    (h𝒜m (prod_mem hS (singleton_mem (trans hQ hr₀))) hconst) hR fun k hk x hx ↦ by
      have hkV := trans hω hk
      have hxV := trans h𝒜 hx
      have hxf := (ZFSet.mem_sep.mp hx).2
      obtain ⟨F, hF, hFf, h⟩ := exists_selector_of_definable hS hQ (P := fun t r ↦
        dom t = insert k k → ∀ r' ∈ Q₀, ZFSet.pair (restrict t k) r' ∈ x → ZFSet.pair r' p₀ ∈ L →
          Step A B D L Q₀ f p₀ t r' r) (by unfold Step Agr; zfdef) fun t ht ↦ by
            by_cases h : ∃ r' ∈ Q₀, ZFSet.pair (restrict t k) r' ∈ x ∧ ZFSet.pair r' p₀ ∈ L
            · obtain ⟨r', hr', h1, h2⟩ := h
              obtain ⟨r, hr, h3⟩ := choice ht hr' h2
              refine ⟨r, hr, fun _ r'' _ h4 _ ↦ ?_⟩
              obtain rfl := (isFunction_of_isFunc hxf).2 _ _ _ h1 h4
              exact h3
            · exact ⟨p₀, hp, fun _ r' hr' h1 h2 ↦ (h ⟨r', hr', h1, h2⟩).elim⟩
      refine ⟨F, h𝒜m hF hFf, fun t ht hd r' hr' h1 h2 ↦ ⟨apply F t, apply_mem_codomain hFf ht, ?_,
        h t ht hd r' hr' h1 h2⟩⟩
      exact pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ ht)
  -- The chosen conditions.
  let ρ (n : ℕ) (t : ZFSet.{u}) : ZFSet.{u} := apply (apply g (zfNat n)) t
  have hgA (n : ℕ) := (ZFSet.mem_sep.mp (apply_mem_codomain hgf (zfNat_mem_omega n))).2
  have hρ (n : ℕ) {t : ZFSet.{u}} (ht : t ∈ finSeqs A) :
      ZFSet.pair t (ρ n t) ∈ apply g (zfNat n) ∧ ρ n t ∈ Q₀ :=
    ⟨pair_apply_mem (isFunction_of_isFunc (hgA n)) ((dom_eq_of_isFunc (hgA n)).symm ▸ ht),
      apply_mem_codomain (hgA n) ht⟩
  have hρe (n : ℕ) {t r : ZFSet.{u}} (h : ZFSet.pair t r ∈ apply g (zfNat n)) : r = ρ n t :=
    (apply_eq_of_mem (isFunction_of_isFunc (hgA n)) h).symm
  have hAgr {r s t : ZFSet.{u}} (h : Agr A B D L f p₀ r t) (hst : s ⊆ t) : Agr A B D L f p₀ r s :=
    ⟨h.1, fun t' ht' h' ↦ h.2 t' ht' (h'.trans hst)⟩
  have hdom {s : ZFSet.{u}} {m n : ℕ} (h : dom s = zfNat m) (h' : dom s = zfNat n) : m = n := by
    have := h.symm.trans h'
    exact le_antisymm (zfNat_subset_iff.mp (this ▸ fun _ h ↦ h))
      (zfNat_subset_iff.mp (this ▸ fun _ h ↦ h))
  have hzero {t : ZFSet.{u}} (ht : t ∈ finSeqs A) (hdt : dom t = zfNat 0) : t = ∅ :=
    (ZFSet.eq_empty _).mpr fun z hz ↦ by
      obtain ⟨a, c, rfl⟩ := (PartitionPromise.seq_isFunction ht).1 z hz
      exact ZFSet.notMem_empty a (hdt ▸ mem_dom.mpr ⟨c, hz⟩ : a ∈ zfNat 0)
  have h0 : ρ 0 ∅ = r₀ := by
    refine (hρe 0 ?_).symm
    rw [show apply g (zfNat 0) = _ from hg0]
    exact ZFSet.pair_mem_prod.mpr ⟨hempty, ZFSet.mem_singleton.mpr rfl⟩
  have hpred {n : ℕ} {t : ZFSet.{u}} (ht : t ∈ finSeqs A) (hdt : dom t = zfNat (n + 1)) :=
    PartitionPromise.restrict_seq (n := zfNat n) ht
      (by rw [hdt]; exact zfNat_subset_iff.mpr (Nat.le_succ n)) (zfNat_mem_omega n)
  have below (n : ℕ) : ∀ t ∈ finSeqs A, dom t = zfNat n → ZFSet.pair (ρ n t) p₀ ∈ L := by
    induction n with
    | zero =>
      intro t ht hdt
      obtain rfl := hzero ht hdt
      exact h0 ▸ hstep₀.1
    | succ n ih =>
      intro t ht hdt
      obtain ⟨h1, -, h3, -⟩ := hpred ht hdt
      obtain ⟨r, hr, h5, h6⟩ := hgs _ (zfNat_mem_omega n) t ht hdt _ (hρ n h1).2 (hρ n h1).1
        (ih _ h1 h3)
      exact hρe (n + 1) h5 ▸ h6.1
  have steps {n : ℕ} {t : ZFSet.{u}} (ht : t ∈ finSeqs A) (hdt : dom t = zfNat (n + 1)) :
      Step A B D L Q₀ f p₀ t (ρ n (restrict t (zfNat n))) (ρ (n + 1) t) := by
    obtain ⟨h1, -, h3, -⟩ := hpred ht hdt
    obtain ⟨r, hr, h5, h6⟩ := hgs _ (zfNat_mem_omega n) t ht hdt _ (hρ n h1).2 (hρ n h1).1
      (below n _ h1 h3)
    exact hρe (n + 1) h5 ▸ h6
  -- The function `f` is followed as long as possible.
  have follow (n : ℕ) {t : ZFSet.{u}} (ht : t ∈ finSeqs A) (hdt : dom t = zfNat n)
      (h : ∃ r₁ ∈ Q₀, Agr A B D L f p₀ r₁ t) : Agr A B D L f p₀ (ρ n t) t := by
    cases n with
    | zero =>
      obtain rfl := hzero ht hdt
      exact h0 ▸ hstep₀.2.resolve_right fun h' ↦ h'.1 h
    | succ n => exact (steps ht hdt).2.resolve_right fun h' ↦ h'.1 h
  have key (n : ℕ) : ∀ t ∈ finSeqs A, dom t = zfNat n → ∀ s ∈ finSeqs A, s ⊆ t → ∀ m : ℕ,
      dom s = zfNat m → ∃ X ∈ B, ZFSet.pair (ρ m s) (ZFSet.pair s X) ∈ D ∧
        ZFSet.pair (ρ n t) (ZFSet.pair s X) ∈ D := by
    have good {n : ℕ} {t : ZFSet.{u}} (h1 : Agr A B D L f p₀ (ρ n t) t) (ht : t ∈ finSeqs A) :
        ∀ s ∈ finSeqs A, s ⊆ t → ∀ m : ℕ, dom s = zfNat m → ∃ X ∈ B,
          ZFSet.pair (ρ m s) (ZFSet.pair s X) ∈ D ∧ ZFSet.pair (ρ n t) (ZFSet.pair s X) ∈ D := by
      intro s hs hst m hm
      obtain ⟨X, hX, h2, h3⟩ := h1.2 s hs hst
      obtain ⟨X', hX', h4, h5⟩ := (follow m hs hm ⟨_, (hρ n ht).2, hAgr h1 hst⟩).2 s hs
        fun _ h ↦ h
      obtain rfl := hfu _ _ _ h2 h4
      exact ⟨X, hX, h5, h3⟩
    induction n with
    | zero =>
      intro t ht hdt
      obtain rfl := hzero ht hdt
      rcases hstep₀.2 with h | h
      · exact good (h0 ▸ h) ht
      intro s hs hst m hm
      obtain rfl : s = ∅ := (ZFSet.eq_empty _).mpr fun z hz ↦ ZFSet.notMem_empty z (hst hz)
      obtain rfl := hdom hm hdt
      obtain ⟨X, hX, h2⟩ := h.2.2
      rw [h0]
      exact ⟨X, hX, h2, h2⟩
    | succ n ih =>
      intro t ht hdt
      obtain ⟨h1, h2, h3, h4⟩ := hpred ht hdt
      rcases (steps ht hdt).2 with h7 | ⟨-, h7, X, hX, h8⟩
      · exact good h7 ht
      intro s hs hst m hm
      by_cases he : s = t
      · subst he
        obtain rfl := hdom hm hdt
        exact ⟨X, hX, h8, h8⟩
      -- Proper initial segments are initial segments of the predecessor.
      have h9 : m ≤ n := by
        by_contra! hlt
        refine he (ZFSet.ext fun x ↦ ⟨fun hx ↦ hst hx, fun hx ↦ PartitionPromise.seq_eq
          (PartitionPromise.seq_isFunction ht) (fun _ h ↦ h) hst ?_ hx⟩)
        rw [hdt, hm]
        exact zfNat_subset_iff.mpr hlt
      obtain ⟨X', hX', h11, h12⟩ := ih _ h1 h3 s hs
        (h4 s hst (by rw [hm]; exact zfNat_subset_iff.mpr h9)) m hm
      exact ⟨X', hX', h11, hdown _ (hρ n h1).2 _ (hρ _ ht).2 h7 _ h12⟩
  -- The function.
  let e := ZFSet.sep (fun z ↦ ∃ t ∈ finSeqs A, ∃ X ∈ B, z = ZFSet.pair t X ∧ ∃ x ∈ 𝒜,
    ZFSet.pair (dom t) x ∈ g ∧ ∃ r ∈ Q₀, ZFSet.pair t r ∈ x ∧ ZFSet.pair r z ∈ D)
      (ZFSet.prod (finSeqs A) B)
  have he : e ∈ V := sep_mem_of_definable (by zfdef) (prod_mem hS hB)
  have hem {t X : ZFSet.{u}} {n : ℕ} (ht : t ∈ finSeqs A) (hn : dom t = zfNat n) (hX : X ∈ B) :
      ZFSet.pair t X ∈ e ↔ ZFSet.pair (ρ n t) (ZFSet.pair t X) ∈ D := by
    have hgn : ZFSet.pair (zfNat n) (apply g (zfNat n)) ∈ g :=
      pair_apply_mem (isFunction_of_isFunc hgf)
        ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_omega n)
    constructor
    · intro h
      obtain ⟨-, t', -, X', -, he, x, -, h1, r, -, h2, h3⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [hn] at h1
      obtain rfl := (isFunction_of_isFunc hgf).2 _ _ _ h1 hgn
      exact hρe n h2 ▸ h3
    · intro h
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hX⟩, t, ht, X, hX, rfl, _,
        apply_mem_codomain hgf (zfNat_mem_omega n), hn ▸ hgn, _, (hρ n ht).2, (hρ n ht).1, h⟩
  have hnat {t : ZFSet.{u}} (ht : t ∈ finSeqs A) : ∃ n : ℕ, dom t = zfNat n :=
    mem_omega_iff.mp (PartitionPromise.dom_seq ht)
  refine ⟨e, he, fun t ht ↦ ?_, fun u hu ↦ ?_, fun u hu ⟨r, hr, h1, h2⟩ t ht htu ↦ ?_⟩
  · obtain ⟨n, hn⟩ := hnat ht
    obtain ⟨X, hX, h, -⟩ := key n t ht hn t ht (fun _ h ↦ h) n hn
    refine ⟨X, hX, (hem ht hn hX).mpr h, fun X' h' ↦ ?_⟩
    have hX' := (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp h').1).2
    exact huniq _ _ _ _ ((hem ht hn hX').mp h') h
  · obtain ⟨n, hn⟩ := hnat hu
    refine ⟨_, (hρ n hu).2, below n u hu hn, fun t ht htu ↦ ?_⟩
    obtain ⟨m, hm⟩ := hnat ht
    obtain ⟨X, hX, h1, h2⟩ := key n u hu hn t ht htu m hm
    exact ⟨X, hX, (hem ht hm hX).mpr h1, h2⟩
  · obtain ⟨m, hm⟩ := hnat ht
    obtain ⟨X, hX, h3, h4⟩ := (follow m ht hm ⟨r, hr, hAgr ⟨h1, h2⟩ htu⟩).2 t ht fun _ h ↦ h
    exact ⟨X, hX, (hem ht hm hX).mpr h4, h3⟩

section Quotient

open RandomGuess (Proj)

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {j k r₀ W : ZFSet.{u}}

/-- **Interpretations in a generic extension.** Let `P` be a projection of `Q`, and let `G` be a
generic set for `P` which contains the projection of `r₀`. In the extension by `G` there is an
interpretation of a table for `Q` below `r₀`, by conditions with projections in `G`. It follows a
given function as long as this is possible. -/
theorem exists_follow (hpr : Proj P Q k) (hS : finSeqs A ∈ M.carrier) (hB : B ∈ M.carrier)
    (hk : k ∈ M.carrier) (hD : Tab A B W Q j D) (hDM : D ∈ M.carrier) (hG : IsGeneric P G)
    (hr₀ : r₀ ∈ Q.P) (hr₀G : restrict r₀ k ∈ G) (hf : f ∈ (M.extend P hG).carrier)
    (hfu : ∀ t X X', ZFSet.pair t X ∈ f → ZFSet.pair t X' ∈ f → X = X') :
    ∃ e ∈ (M.extend P hG).carrier,
      (∀ t ∈ finSeqs A, ∃ X ∈ B, ZFSet.pair t X ∈ e ∧ ∀ X', ZFSet.pair t X' ∈ e → X' = X) ∧
      (∀ u ∈ finSeqs A, ∃ r ∈ Q.P, Q.Le r r₀ ∧ restrict r k ∈ G ∧ ∀ t ∈ finSeqs A, t ⊆ u →
        ∃ X ∈ B, ZFSet.pair t X ∈ e ∧ ZFSet.pair r (ZFSet.pair t X) ∈ D) ∧
      ∀ u ∈ finSeqs A, (∃ r ∈ Q.P, Q.Le r r₀ ∧ restrict r k ∈ G ∧ ∀ t ∈ finSeqs A, t ⊆ u →
        ∃ X ∈ B, ZFSet.pair t X ∈ f ∧ ZFSet.pair r (ZFSet.pair t X) ∈ D) → ∀ t ∈ finSeqs A,
          t ⊆ u → ∃ X ∈ B, ZFSet.pair t X ∈ e ∧ ZFSet.pair t X ∈ f := by
  have hsub {x : ZFSet.{u}} (hx : x ∈ M.carrier) : x ∈ (M.extend P hG).carrier :=
    subset_genericExtension _ hG.one_mem hx
  have hQM := Q.P_mem
  have hS' := hsub hS
  have hB' := hsub hB
  have hk' := hsub hk
  have hD' := hsub hDM
  have hQ' := hsub Q.P_mem
  have hL' := hsub Q.le_mem
  have hr' := hsub (trans Q.P_mem hr₀)
  have hGE : genericSet P G ∈ (M.extend P hG).carrier :=
    genericSet_mem_genericExtension P hG.toIsFilter
  have hGm {x : ZFSet.{u}} : x ∈ genericSet P G ↔ x ∈ G := mem_genericSet hG.subset
  let Q₀ := ZFSet.sep (fun r ↦ restrict r k ∈ genericSet P G) Q.P
  have hQ₀ : Q₀ ∈ (M.extend P hG).carrier := sep_mem_of_definable (by zfdef) hQ'
  have hm {r : ZFSet.{u}} : r ∈ Q₀ ↔ r ∈ Q.P ∧ restrict r k ∈ G := by
    unfold Q₀
    rw [ZFSet.mem_sep, hGm]
  obtain ⟨e, he, h1, h2, h3⟩ := exists_branchwise (A := A) hS' hB' hQ₀ hL' hD' hf
    (hm.mpr ⟨hr₀, hr₀G⟩) (fun r hr ↦ Q.le_refl r (hm.mp hr).1)
    (fun r _ r' _ r'' _ h1 h2 ↦ ForcingPoset.Le.trans h1 h2) (fun r _ r' _ h x hx ↦ hD.down h hx)
    (fun r t X X' ↦ hD.unique) (fun r hr t ht ↦ by
      obtain ⟨hrQ, hrG⟩ := hm.mp hr
      have hle := definable_le Q
      have htM := trans hS ht
      have hrM := trans hQM hrQ
      obtain ⟨w, hw, ⟨r', hr', h1, rfl, X, hX, h2⟩, -⟩ := hG.meets_definable_denseBelow hrG
        (Q := fun w ↦ ∃ r' ∈ Q.P, Q.Le r' r ∧ w = restrict r' k ∧ ∃ X ∈ B,
          ZFSet.pair r' (ZFSet.pair t X) ∈ D) (by zfdef [hle]) fun v hv hvr ↦ by
          obtain ⟨r₁, h1, rfl⟩ := hpr.glue hrQ hvr
          obtain ⟨r', X, h2, h3⟩ := hD.dense r₁ h1.mem_left t ht
          have h4 := hpr.mono h2
          exact ⟨_, h4.mem_left, h4, r', h2.mem_left, h2.trans h1, rfl, X, (hD.mem h3).2.2, h3⟩
      exact ⟨r', hm.mpr ⟨hr', hw⟩, h1, X, hX, h2⟩) hfu
  refine ⟨e, he, h1, fun u hu ↦ ?_, fun u hu ⟨r, hr, h4, h5, h6⟩ ↦
    h3 u hu ⟨r, hm.mpr ⟨hr, h5⟩, h4, h6⟩⟩
  obtain ⟨r, hr, h4, h5⟩ := h2 u hu
  exact ⟨r, (hm.mp hr).1, h4, (hm.mp hr).2, h5⟩

end Quotient

end TopologyByExample.Forcing.FanIteration
