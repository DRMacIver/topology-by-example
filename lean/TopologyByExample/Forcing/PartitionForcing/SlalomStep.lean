/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitCofinal
public import TopologyByExample.Forcing.PartitionForcing.Approx
import TopologyByExample.Forcing.PPoint.LimitPairs

/-!
# Extending approximations between stages of an iteration

Let `N` be a countable elementary submodel and let `g` be a slalom almost containing every slalom
of `N` of a smaller width. Given an approximation at stage `k`, belonging to `N`, by a slalom
contained in `g`, we find in the extension by a generic filter containing an `N`-generic
condition an approximation at a later stage `l` with the same properties which moreover puts a
prescribed number of values into `g`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel PPointLimit

/-- From the index `n` on, the values of the width `ρ` are larger than `j`. -/
def Thr (ρ j n : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, n ⊆ m → ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair m a ∈ ρ → j ∈ a

section Relations

variable {V : Set ZFSet.{u}} [TransitiveModel V] {c : ℕ → ℕ} {ρ : ZFSet.{u}}

/-- The threshold relation of a width is definable. -/
theorem definable_thr (hρ : ρ ∈ V) : Definable2 V (Thr ρ) := by
  unfold Thr
  zfdef

omit [TransitiveModel V] in
/-- The threshold relation in terms of the function represented by the width. -/
theorem Width.thr_iff (hc : Width V c ρ) (j n : ℕ) :
    Thr ρ (zfNat j) (zfNat n) ↔ ∀ m, n ≤ m → j < c m := by
  constructor
  · intro h m hm
    obtain ⟨i, hi, he⟩ := mem_zfNat_nat_iff.mp
      (h _ (zfNat_mem_omega m) (zfNat_subset_iff.mpr hm) _ (zfNat_mem_omega _) (hc.val m))
    exact zfNat_injective he ▸ hi
  · intro h m hm hnm a _ hma
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain rfl := hc.eq hma
    exact mem_zfNat_nat_iff.mpr ⟨j, h m (zfNat_subset_iff.mp hnm), rfl⟩

/-- Below `s`, the slalom `Z'` approximates at stage `l`, and where the width is not above `j`
the values lie in the old slalom `Z`, which there contains `Z'`. -/
def Cand (Q : ForcingPoset V) (D ρ X : ZFSet.{u}) (c : ℕ → ℕ) (l s Z j q Z' : ZFSet.{u}) : Prop :=
  Q.Le q s ∧ Slim V X c Z' ∧ App Q D l q Z' ∧ ∀ n ∈ ZFSet.omega.{u}, ¬ Thr ρ j n →
    Hit Q D q Z n ∧ ∀ x ∈ X, ZFSet.pair n x ∈ Z' → ZFSet.pair n x ∈ Z

/-- Where the width is above `j`, the slalom `Z'` is contained in `T`. -/
def Big (ρ X T j Z' : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, Thr ρ j n → ∀ x ∈ X, ZFSet.pair n x ∈ Z' → ZFSet.pair n x ∈ T

/-- The condition `t` lies below the projection of a candidate of index `j`. -/
def Meet (Q : ForcingPoset V) (D ρ X : ZFSet.{u}) (c : ℕ → ℕ) (k l s Z T j t : ZFSet.{u}) : Prop :=
  ∃ q ∈ Q.P, ∃ Z' ∈ TransitiveModel.powersetIn V (ZFSet.prod ZFSet.omega X),
    Q.Le t (restrict q k) ∧ Cand Q D ρ X c l s Z j q Z' ∧ Big ρ X T j Z'

/-- Candidates of all indices are met densely below `t`. -/
def Good (Q : ForcingPoset V) (D ρ X : ZFSet.{u}) (c : ℕ → ℕ) (k l s Z T t : ZFSet.{u}) : Prop :=
  ∀ j ∈ ZFSet.omega.{u}, ∀ v ∈ Q.P, v = restrict v k → Q.Le v t →
    ∃ u ∈ Q.P, u = restrict u k ∧ Q.Le u v ∧ Meet Q D ρ X c k l s Z T j u

/-- Some slalom of the given width is good at `t`. -/
def Found (Q : ForcingPoset V) (D ρ X : ZFSet.{u}) (c d : ℕ → ℕ) (k l s Z t : ZFSet.{u}) : Prop :=
  ∃ T ∈ TransitiveModel.powersetIn V (ZFSet.prod ZFSet.omega X),
    Slim V X d T ∧ Good Q D ρ X c k l s Z T t

/-- The operations for finding conditions and slaloms inside a submodel. -/
structure Closed (N : ZFSet.{u}) (Q : ForcingPoset V) (β D ρ X Y : ZFSet.{u}) (c d : ℕ → ℕ) :
    Prop where
  first : ClosedSections N Q.P [β, β, Q.P, Y] fun ν ↦ ν 0 = restrict (ν 0) (ν 1) ∧
    (Found Q D ρ X c d (ν 1) (ν 2) (ν 3) (ν 4) (ν 0) ∨ ∀ u ∈ Q.P, u = restrict u (ν 1) →
      Q.Le u (ν 0) → ¬ Found Q D ρ X c d (ν 1) (ν 2) (ν 3) (ν 4) u)
  slalom : ClosedSections N Y [β, β, Q.P, Y, Q.P] fun ν ↦ Slim V X d (ν 0) ∧
    Good Q D ρ X c (ν 1) (ν 2) (ν 3) (ν 4) (ν 0) (ν 5)
  second : ClosedSections N Q.P [β, β, Q.P, Y, Y, ZFSet.omega, Q.P] fun ν ↦
    ν 0 = restrict (ν 0) (ν 1) ∧ ((¬ ∃ v ∈ Q.P, Q.Le v (ν 0) ∧ Q.Le v (ν 7)) ∨
      Meet Q D ρ X c (ν 1) (ν 2) (ν 3) (ν 4) (ν 5) (ν 6) (ν 0))
  pair : ClosedSections N (ZFSet.prod Q.P Y) [β, β, Q.P, Y, Y, ZFSet.omega, Q.P] fun ν ↦
    ∃ q ∈ Q.P, ∃ Z' ∈ Y, ν 0 = ZFSet.pair q Z' ∧ Q.Le (ν 7) (restrict q (ν 1)) ∧
      Cand Q D ρ X c (ν 2) (ν 3) (ν 4) (ν 6) q Z' ∧ Big ρ X (ν 5) (ν 6) Z'

/-- A single parameter makes all operations available. -/
theorem Table.exists_code {Q : ForcingPoset V} {p X D β δ : ZFSet.{u}} {d : ℕ → ℕ}
    (hD : Table Q p X D) (hβ : β ∈ V) (hc : Width V c ρ) (hd : Width V d δ) :
    ∃ T ∈ V, ∀ θ N, Model V θ N → T ∈ N → Closed N Q β D ρ X
      (TransitiveModel.powersetIn V (ZFSet.prod ZFSet.omega X)) c d := by
  have hP := Q.P_mem
  have hX := hD.set
  have hY := powersetIn_mem (M := V) (prod_mem omega_mem hX)
  have hω := omega_mem (M := V)
  have hle := definable_le Q
  have hh := hD.definable_hit
  have ha := hD.definable_app
  have ht := definable_thr hc.mem
  have hs := definable_slim hc hX
  have hs' := definable_slim hd hX
  obtain ⟨T₁, h₁, hT₁⟩ := code_sections (V := V)
    (domains := [β, β, Q.P, TransitiveModel.powersetIn V (ZFSet.prod ZFSet.omega X)]) hP
    (by simp [hβ, hP, hY]) (R := fun ν ↦ ν 0 = restrict (ν 0) (ν 1) ∧
    (Found Q D ρ X c d (ν 1) (ν 2) (ν 3) (ν 4) (ν 0) ∨ ∀ u ∈ Q.P, u = restrict u (ν 1) →
      Q.Le u (ν 0) → ¬ Found Q D ρ X c d (ν 1) (ν 2) (ν 3) (ν 4) u))
    (by unfold Found Good Meet Cand Big; zfdef [hle, hh, ha, ht, hs, hs'])
  obtain ⟨T₂, h₂, hT₂⟩ := code_sections (V := V)
    (domains := [β, β, Q.P, TransitiveModel.powersetIn V (ZFSet.prod ZFSet.omega X), Q.P]) hY
    (by simp [hβ, hP, hY]) (R := fun ν ↦ Slim V X d (ν 0) ∧
    Good Q D ρ X c (ν 1) (ν 2) (ν 3) (ν 4) (ν 0) (ν 5))
    (by unfold Good Meet Cand Big; zfdef [hle, hh, ha, ht, hs, hs'])
  obtain ⟨T₃, h₃, hT₃⟩ := code_sections (V := V)
    (domains := [β, β, Q.P, TransitiveModel.powersetIn V (ZFSet.prod ZFSet.omega X),
      TransitiveModel.powersetIn V (ZFSet.prod ZFSet.omega X), ZFSet.omega, Q.P]) hP
    (by simp [hβ, hP, hY, hω]) (R := fun ν ↦
    ν 0 = restrict (ν 0) (ν 1) ∧ ((¬ ∃ v ∈ Q.P, Q.Le v (ν 0) ∧ Q.Le v (ν 7)) ∨
      Meet Q D ρ X c (ν 1) (ν 2) (ν 3) (ν 4) (ν 5) (ν 6) (ν 0)))
    (by unfold Meet Cand Big; zfdef [hle, hh, ha, ht, hs, hs'])
  obtain ⟨T₄, h₄, hT₄⟩ := code_sections (V := V)
    (domains := [β, β, Q.P, TransitiveModel.powersetIn V (ZFSet.prod ZFSet.omega X),
      TransitiveModel.powersetIn V (ZFSet.prod ZFSet.omega X), ZFSet.omega, Q.P]) (prod_mem hP hY)
    (by simp [hβ, hP, hY, hω]) (R := fun ν ↦
    ∃ q ∈ Q.P, ∃ Z' ∈ TransitiveModel.powersetIn V (ZFSet.prod ZFSet.omega X),
      ν 0 = ZFSet.pair q Z' ∧ Q.Le (ν 7) (restrict q (ν 1)) ∧
      Cand Q D ρ X c (ν 2) (ν 3) (ν 4) (ν 6) q Z' ∧ Big ρ X (ν 5) (ν 6) Z')
    (by unfold Cand Big; zfdef [hle, hh, ha, ht, hs, hs'])
  refine ⟨_, TransitiveModel.pair_mem h₁
    (TransitiveModel.pair_mem h₂ (TransitiveModel.pair_mem h₃ h₄)), fun θ N hm hN ↦ ?_⟩
  obtain ⟨n₁, hN⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
  obtain ⟨n₂, hN⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
  obtain ⟨n₃, n₄⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
  exact ⟨hT₁ θ N hm n₁, hT₂ θ N hm n₂, hT₃ θ N hm n₃, hT₄ θ N hm n₄⟩

end Relations

/-- A sequence of nonempty sets has a choice function in the model. -/
theorem exists_selection {W : Set ZFSet.{u}} [TransitiveModel W] {A F : ZFSet.{u}} (hA : A ∈ W)
    (hF : F ∈ W) (h : ∀ n : ℕ, ∃ y ∈ A, ZFSet.pair (zfNat n) y ∈ F) :
    ∃ h ∈ W, ∃ a : ℕ → ZFSet.{u}, (∀ n, a n ∈ A ∧ ZFSet.pair (zfNat n) (a n) ∈ F) ∧
      ∀ (n : ℕ) y, ZFSet.pair (zfNat n) y ∈ h ↔ y = a n := by
  obtain ⟨x₀, hx₀, -⟩ := h 0
  obtain ⟨e, he, hef, a, b, -, -, hab, hstep⟩ := partial_sequence (V := W) (A := A) (B := {∅}) hA
    (singleton_mem (empty_mem _)) hx₀ (ZFSet.mem_singleton.mpr rfl)
    (R := fun n _ _ c _ ↦ ZFSet.pair n c ∈ F) (by zfdef)
  have hmem (n : ℕ) : a n ∈ A ∧ b n = ∅ := by
    have := apply_mem_codomain hef (zfNat_mem_omega n)
    rw [hab] at this
    exact ⟨(ZFSet.pair_mem_prod.mp this).1, ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp this).2⟩
  have hent (n : ℕ) (c) : ZFSet.pair (zfNat n) (ZFSet.pair c ∅) ∈ e ↔ c = a n := by
    have hh' := isFunction_of_isFunc hef
    constructor
    · intro hc
      have := apply_eq_of_mem hh' hc
      rw [hab] at this
      exact (ZFSet.pair_inj.mp this).1.symm
    · rintro rfl
      have := pair_apply_mem hh' ((dom_eq_of_isFunc hef).symm ▸ zfNat_mem_omega n)
      rwa [hab, (hmem n).2] at this
  have hd : Definable2 W fun n y ↦ ZFSet.pair (insert n n) (ZFSet.pair y ∅) ∈ e := by zfdef
  refine ⟨_, pairSep_mem hd omega_mem hA, fun n ↦ a (n+1), fun n ↦ ⟨(hmem _).1, ?_⟩, fun n y ↦ ?_⟩
  · obtain ⟨y, hy, hF⟩ := h n
    exact hstep n ⟨y, hy, ∅, ZFSet.mem_singleton.mpr rfl, hF⟩
  · constructor
    · intro h
      obtain ⟨_, -, _, -, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact (hent (n+1) y).mp h
    · rintro rfl
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _, (hmem _).1, rfl, (hent (n+1) _).mpr rfl⟩

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l s p q X D Z ρ θ N g : ZFSet.{u}} {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ}
  {hl : l ∈ insert κ κ} {G : Set ZFSet.{u}} {c : ℕ → ℕ}

/-- A slalom on `X` belongs to the power set of `ω × X` in the model. -/
theorem Slim.mem_powerset {V : Set ZFSet.{u}} [TransitiveModel V] (hX : X ∈ V)
    (h : Slim V X c Z) : Z ∈ TransitiveModel.powersetIn V (ZFSet.prod ZFSet.omega X) :=
  (mem_powersetIn (prod_mem omega_mem hX)).mpr ⟨h.mem, h.sub⟩

/-- Two families of sets `Z₁` and `Z₂` indexed by `ω` have a mixture in the model which agrees with
`Z₁` where the width is above `j` and with `Z₂` elsewhere. -/
theorem exists_mixture_of_subset {V : Set ZFSet.{u}} [TransitiveModel V] {Y ρ j Z₁ Z₂ : ZFSet.{u}}
    (hY : Y ∈ V) (hρ : ρ ∈ V) (hj : j ∈ V) (hm₁ : Z₁ ∈ V) (hm₂ : Z₂ ∈ V)
    (h₁ : Z₁ ⊆ ZFSet.prod ZFSet.omega Y) (h₂ : Z₂ ⊆ ZFSet.prod ZFSet.omega Y) :
    ∃ Z ∈ V, Z ⊆ ZFSet.prod ZFSet.omega Y ∧ ∀ n ∈ ZFSet.omega.{u}, ∀ x,
      (Thr ρ j n → (ZFSet.pair n x ∈ Z ↔ ZFSet.pair n x ∈ Z₁)) ∧
      (¬ Thr ρ j n → (ZFSet.pair n x ∈ Z ↔ ZFSet.pair n x ∈ Z₂)) := by
  have ht := definable_thr hρ
  let R n x := (Thr ρ j n ∧ ZFSet.pair n x ∈ Z₁) ∨ (¬ Thr ρ j n ∧ ZFSet.pair n x ∈ Z₂)
  have hi {n x} : ZFSet.pair n x ∈ ZFSet.pairSep R ZFSet.omega Y ↔ R n x := by
    rw [pair_mem_pairSep]
    refine ⟨And.right ∘ And.right, fun h ↦ ?_⟩
    have := ZFSet.pair_mem_prod.mp (h.elim (fun h ↦ h₁ h.2) fun h ↦ h₂ h.2)
    exact ⟨this.1, this.2, h⟩
  refine ⟨_, pairSep_mem (by unfold R; zfdef [ht]) omega_mem hY, fun z hz ↦ ?_, fun n _ x ↦
    ⟨fun h ↦ hi.trans ⟨fun h' ↦ h'.elim (·.2) fun h' ↦ (h'.1 h).elim, fun h' ↦ .inl ⟨h, h'⟩⟩,
      fun h ↦ hi.trans ⟨fun h' ↦ h'.elim (fun h' ↦ (h h'.1).elim) (·.2), fun h' ↦ .inr ⟨h, h'⟩⟩⟩⟩
  obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩

/-- Use one slalom where the width is above `j` and the other elsewhere. -/
private theorem exists_mixture {V : Set ZFSet.{u}} [TransitiveModel V] {j Z₁ Z₂ : ZFSet.{u}}
    (hX : X ∈ V) (hc : Width V c ρ) (hj : j ∈ V) (h₁ : Slim V X c Z₁) (h₂ : Slim V X c Z₂) :
    ∃ Z, Slim V X c Z ∧ ∀ n ∈ ZFSet.omega.{u}, ∀ x,
      (Thr ρ j n → (ZFSet.pair n x ∈ Z ↔ ZFSet.pair n x ∈ Z₁)) ∧
      (¬ Thr ρ j n → (ZFSet.pair n x ∈ Z ↔ ZFSet.pair n x ∈ Z₂)) := by
  obtain ⟨Z, hZ, hs, key⟩ := exists_mixture_of_subset hX hc.mem hj h₁.mem h₂.mem h₁.sub h₂.sub
  refine ⟨Z, ⟨hZ, hs, fun n ↦ ?_⟩, key⟩
  have hk := key _ (zfNat_mem_omega n)
  by_cases h : Thr ρ j (zfNat n)
  · exact (Set.encard_le_encard fun x hx ↦ ((hk x).1 h).mp hx).trans (h₁.bound n)
  · exact (Set.encard_le_encard fun x hx ↦ ((hk x).2 h).mp hx).trans (h₂.bound n)

/-- Candidates of every index occur in the generic extension. -/
theorem exists_cand (hkb : k ⊆ β) (hlb : l ⊆ β) (hD : Table (P S hβ) p X D)
    (hc : Width M.carrier c ρ) (hcg : Grows c) (h1 : ∀ n, 1 ≤ c n)
    (hsl : ∀ K (hK : IsGeneric (P S hl) K), Slalom M.carrier (M.extend _ hK).carrier)
    (hs : (P S hβ).Le s p) (hZ : Slim M.carrier X c Z) (ha : App (P S hβ) D k s Z)
    (hG : IsGeneric (P S hk) G) (hg : restrict s k ∈ G) (j : ℕ) :
    ∃ q ∈ (P S hβ).P, restrict q k ∈ G ∧ ∃ Z', Cand (P S hβ) D ρ X c l s Z (zfNat j) q Z' := by
  have hZm := hZ.mem
  have hX := hD.set
  have hP := (P S hβ).P_mem
  have hkV := csIter_mem_M S hk
  have hlV := csIter_mem_M S hl
  have hsV : s ∈ M.carrier := trans hP hs.mem_left
  have hY := powersetIn_mem (M := M.carrier) (prod_mem omega_mem hX)
  have hjV : zfNat.{u} j ∈ M.carrier := trans omega_mem (zfNat_mem_omega j)
  obtain ⟨m, hm⟩ := hcg (j+1)
  have hthr (n) (hn : n ∈ ZFSet.omega.{u}) (h : ¬ Thr ρ (zfNat j) n) : n ∈ zfNat m := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine mem_zfNat_nat_iff.mpr ⟨n, not_le.mp fun hmn ↦ h ?_, rfl⟩
    exact (hc.thr_iff j n).mpr fun i hi ↦ hm i (hmn.trans hi)
  obtain ⟨q₁, hq₁, hqG, hhit⟩ := ha.generic hkb hD hZm hs.mem_left hG hg (zfNat_mem_omega m)
  have hle := definable_le (P S hβ)
  have hle' := definable_le (P S hk)
  have hh := hD.definable_hit
  have hap := hD.definable_app
  have ht := definable_thr hc.mem
  have hsd := definable_slim hc hX
  obtain ⟨t, ht, ⟨q, hq, Z', -, htq, h⟩, -⟩ := hG.meets_definable_denseBelow hqG
    (Q := fun t ↦ ∃ q ∈ (P S hβ).P, ∃ Z' ∈ TransitiveModel.powersetIn M.carrier
      (ZFSet.prod ZFSet.omega X), (P S hk).Le t (restrict q k) ∧
      Cand (P S hβ) D ρ X c l s Z (zfNat j) q Z')
    (by unfold Cand; zfdef [hle, hle', hh, hap, ht, hsd]) (fun v hv hvs ↦ by
      obtain ⟨hw, he, hwq, -⟩ := csIterConcat_props S hk hβ hkb hv hq₁.mem_left hvs
      obtain ⟨K, hK, hwK⟩ := exists_generic M (P S hl) (res_mem hl hw)
      obtain ⟨r, hr, -, Z₁, hZ₁, hrZ⟩ := (hsl K hK).exists_app hlb hD
        (hwq.trans (hq₁.trans hs)) hK hwK hc hcg h1
      obtain ⟨Z', hZ', hmix⟩ := exists_mixture hX hc hjV hZ₁ hZ
      have hrv := csIter_le_restrict S hk hβ hr
      rw [he] at hrv
      have hold (n) (hn : n ∈ ZFSet.omega.{u}) (h : ¬ Thr ρ (zfNat j) n) :
          Hit (P S hβ) D r Z n := (hhit n (hthr n hn h)).below (hr.trans hwq)
      refine ⟨_, hrv.mem_left, hrv, r, hr.mem_left, Z', hZ'.mem_powerset hX, .refl hrv.mem_left,
        hr.trans (hwq.trans hq₁), hZ', fun i hi t ht ↦ ?_, fun n hn h ↦
          ⟨hold n hn h, fun x _ ↦ ((hmix n hn x).2 h).mp⟩⟩
      obtain ⟨q, hqr, hqt, hh⟩ := hrZ i hi t ht
      refine ⟨q, hqr, hqt, fun n hn ↦ ?_⟩
      have hnω : n ∈ ZFSet.omega := by
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
        obtain ⟨n, -, rfl⟩ := mem_zfNat_nat_iff.mp hn
        exact zfNat_mem_omega n
      by_cases h : Thr ρ (zfNat j) n
      · exact (hh n hn).enlarge fun x ↦ ((hmix n hnω x).1 h).mpr
      · exact ((hold n hnω h).below hqr).enlarge fun x ↦ ((hmix n hnω x).2 h).mpr)
  exact ⟨q, hq, hG.upward ht htq.mem_right htq, Z', h⟩

/-- Some ground slalom covers candidates of all indices. -/
theorem exists_found (hkb : k ⊆ β) (hD : Table (P S hβ) p X D) (hc : Width M.carrier c ρ)
    (hcg : Grows c) (h1 : ∀ n, 1 ≤ c n)
    (hslk : ∀ K (hK : IsGeneric (P S hk) K), Slalom M.carrier (M.extend _ hK).carrier)
    (hs : s ∈ (P S hβ).P) (hl : l ∈ M.carrier) (hZ : Z ∈ M.carrier)
    (hG : IsGeneric (P S hk) G)
    (h : ∀ j : ℕ, ∃ q ∈ (P S hβ).P, restrict q k ∈ G ∧ ∃ Z',
      Cand (P S hβ) D ρ X c l s Z (zfNat j) q Z') :
    ∃ u ∈ G, Found (P S hβ) D ρ X c (fun n ↦ c n * c n * c n) k l s Z u := by
  have hX := hD.set
  have hP := (P S hβ).P_mem
  have hkV := csIter_mem_M S hk
  have hsV : s ∈ M.carrier := trans hP hs
  have hY := powersetIn_mem (M := M.carrier) (prod_mem omega_mem hX)
  have hle := definable_le (P S hβ)
  have hle' := definable_le (P S hk)
  have hh := hD.definable_hit
  have hap := hD.definable_app
  have ht := definable_thr hc.mem
  have hsd := definable_slim hc hX
  let C := ZFSet.pairSep (fun j z ↦ ∃ q ∈ (P S hβ).P, ∃ Z' ∈ TransitiveModel.powersetIn M.carrier
    (ZFSet.prod ZFSet.omega X), z = ZFSet.pair q Z' ∧ Cand (P S hβ) D ρ X c l s Z j q Z')
    ZFSet.omega (ZFSet.prod (P S hβ).P (TransitiveModel.powersetIn M.carrier
      (ZFSet.prod ZFSet.omega X)))
  have hC : C ∈ M.carrier := pairSep_mem (by unfold Cand; zfdef [hle, hh, hap, ht, hsd])
    omega_mem (prod_mem hP hY)
  have hCi {j q Z'} : ZFSet.pair j (ZFSet.pair q Z') ∈ C ↔ j ∈ ZFSet.omega ∧ q ∈ (P S hβ).P ∧
      Cand (P S hβ) D ρ X c l s Z j q Z' := by
    constructor
    · intro h
      obtain ⟨_, hj, _, -, heq, q', hq, Z'', -, rfl, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, heq'⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq'
      exact ⟨hj, hq, h⟩
    · rintro ⟨hj, hq, h⟩
      have hZ' := h.2.1.mem_powerset hX
      exact ZFSet.mem_pairSep.mpr ⟨_, hj, _, ZFSet.pair_mem_prod.mpr ⟨hq, hZ'⟩, rfl, _, hq, _, hZ',
        rfl, h⟩
  let W := (M.extend _ hG).carrier
  have hVW : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have hPW := hVW hP
  have hCW := hVW hC
  have hYW := hVW hY
  have hXW := hVW hX
  have hkW := hVW hkV
  have hGW : genericSet (P S hk) G ∈ W := genericSet_mem_genericExtension _ hG.toIsFilter
  have hgs {t} : t ∈ genericSet (P S hk) G ↔ t ∈ G := mem_genericSet hG.subset
  let F := ZFSet.pairSep (fun j Z' ↦ ∃ q ∈ (P S hβ).P, restrict q k ∈ genericSet (P S hk) G ∧
    ZFSet.pair j (ZFSet.pair q Z') ∈ C) ZFSet.omega (TransitiveModel.powersetIn M.carrier
      (ZFSet.prod ZFSet.omega X))
  have hF : F ∈ W := pairSep_mem (by zfdef) omega_mem hYW
  obtain ⟨e, he, a, ha, hea⟩ := exists_selection hYW hF fun j ↦ by
    obtain ⟨q, hq, hqG, Z', h⟩ := h j
    exact ⟨Z', h.2.1.mem_powerset hX, ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega j, _,
      h.2.1.mem_powerset hX, rfl, q, hq, hgs.mpr hqG, hCi.mpr ⟨zfNat_mem_omega j, hq, h⟩⟩⟩
  have haF (j : ℕ) : ∃ q ∈ (P S hβ).P, restrict q k ∈ G ∧
      Cand (P S hβ) D ρ X c l s Z (zfNat j) q (a j) := by
    obtain ⟨_, -, _, -, heq, q, hq, hqG, h⟩ := ZFSet.mem_pairSep.mp (ha j).2
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp heq
    rw [← h₁, ← h₂] at h
    exact ⟨q, hq, hgs.mp hqG, (hCi.mp h).2.2⟩
  have htW := definable_thr (hVW hc.mem)
  let U := ZFSet.pairSep (fun n x ↦ ∃ j ∈ ZFSet.omega.{u}, Thr ρ j n ∧ ∃ Z' ∈
    TransitiveModel.powersetIn M.carrier (ZFSet.prod ZFSet.omega X), ZFSet.pair j Z' ∈ e ∧
      ZFSet.pair n x ∈ Z') ZFSet.omega X
  have hU : U ∈ W := pairSep_mem (by zfdef [htW]) omega_mem hXW
  have hUi {n : ℕ} {x} : ZFSet.pair (zfNat n) x ∈ U ↔
      ∃ j : ℕ, Thr ρ (zfNat j) (zfNat n) ∧ ZFSet.pair (zfNat n) x ∈ a j := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, heq, j, hj, hthr, Z', -, hjZ, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain rfl := (hea j Z').mp hjZ
      exact ⟨j, hthr, h⟩
    · rintro ⟨j, hthr, h⟩
      have hs := ((mem_powersetIn (prod_mem omega_mem hX)).mp (ha j).1).2
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _, (ZFSet.pair_mem_prod.mp (hs h)).2, rfl,
        _, zfNat_mem_omega j, hthr, _, (ha j).1, (hea j _).mpr rfl, h⟩
  have hUs : Slim W X (fun n ↦ c n * c n) U := by
    refine ⟨hU, fun z hz ↦ ?_, fun n ↦ ?_⟩
    · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
    · have hsub : slice U n ⊆ ⋃ j ∈ Finset.range (c n), slice (a j) n := fun x hx ↦ by
        obtain ⟨j, hj, h⟩ := hUi.mp hx
        exact Set.mem_biUnion (x := j)
          (Finset.mem_range.mpr ((hc.thr_iff j n).mp hj n le_rfl)) h
      refine (Set.encard_le_encard hsub).trans ((encard_biUnion_le _ _ (d := c n)
        fun j _ ↦ ?_).trans ?_)
      · obtain ⟨_, _, _, h⟩ := haF j
        exact h.2.1.bound n
      · rw [Finset.card_range]
        norm_cast
  obtain ⟨δ, hδ⟩ := hc.mul hc
  obtain ⟨T, hT, hUT⟩ := (hslk G hG).cover hVW hδ hc hcg h1 hX hUs
  have hTm := hT.mem
  have hmeet := simultaneous_dense hG hG.one_mem omega_mem
    (R := Meet (P S hβ) D ρ X c k l s Z T)
    (by unfold Meet Cand Big; zfdef [hle, hh, hap, ht, hsd])
    (fun j _ t ⟨q, hq, Z', hZ', htq, h⟩ v hv ↦
      ⟨q, hq, Z', hZ', (lift_le hβ hkb hv).trans htq, h⟩) (fun j hj ↦ by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨q, hq, hqG, h⟩ := haF j
      refine ⟨_, hqG, q, hq, _, (ha j).1, lift_le hβ hkb (.refl (hG.subset hqG)), h,
        fun n hn hthr x _ hx ↦ ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact hUT (hUi.mpr ⟨j, hthr, hx⟩))
  obtain ⟨u, hu, -, hd⟩ := hmeet
  refine ⟨u, hu, T, hT.mem_powerset hX, hT, fun j hj v hv hvk hvu ↦ ?_⟩
  have hvk' := (prefix_iff (S := S) (hβ := hβ) hk hkb).mpr ⟨hv, hvk⟩
  obtain ⟨t, ht, h⟩ := hd j hj v
    ((csIter_le_iff_of_mem S hk hβ hkb hvk' (hG.subset hu)).mp hvu)
  have := (prefix_iff (S := S) (hβ := hβ) hk hkb).mp ht.mem_left
  exact ⟨t, this.1, this.2, lift_le hβ hkb ht, h⟩

end TopologyByExample.Forcing.PartitionForcing
