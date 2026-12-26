/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.OneSidedLabels.Conditions
public import TopologyByExample.Forcing.CreatureQSet.Mix
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.PartitionForcing.Slalom
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Internal.DependentChoice

/-!
# Mixing assignments for the one-sided conditions

Suppose that a sequence of assignments of big sets of labels to the nodes of a condition uses only
right labels for more and more functions of the family, at the nodes where there are right labels.
Then restricting the labels by the assignments in longer and longer blocks of levels gives a
condition, if the other functions are almost never fixed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing PartitionForcing.Different

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace Params

/-- The label `d` is right for the index `α`, unless there is no right label in `O`. -/
def Allowed (D : Params M) (Y α : ZFSet.{u}) (j : ℕ) (O : Set ℕ) (d : ℕ) : Prop :=
  (∃ d' ∈ O, D.Right Y α j d') → D.Right Y α j d

/-- Allowed labels at the node `t` of `p`, in the language of set theory. -/
def AllowedOn (D : Params M) (Y p α t d : ZFSet.{u}) : Prop :=
  (∃ d' ∈ ZFSet.omega.{u}, snoc t d' ∈ p ∧
    (ZFSet.pair (ZFSet.pair α (dom t)) d' ∈ D.E ↔ α ∈ Y)) →
  (ZFSet.pair (ZFSet.pair α (dom t)) d ∈ D.E ↔ α ∈ Y)

/-- The two descriptions of allowed labels agree. -/
theorem allowedOn_iff {D : Params M} {Y p t : ZFSet.{u}} (ht : t ∈ Seqs.{u}) {α : ZFSet.{u}}
    {d : ℕ} : D.AllowedOn Y p α t (zfNat d) ↔ D.Allowed Y α (lh t) (nums (lab p t)) d := by
  rw [AllowedOn, dom_eq ht, exists_nat]
  exact imp_congr (exists_congr fun d ↦ and_congr_left fun _ ↦ mem_nums_lab.symm) Iff.rfl

/-- The assignments in the sequence `H` allow big sets of labels at the nodes of `p` of length at
least `l`, and only allowed labels for the first functions in the enumeration `e`. -/
structure OneMixable (D : Params M) (T Y p : ZFSet.{u}) (l n₀ : ℕ) (H e : ZFSet.{u}) : Prop where
  node : ∀ n t, (labels H n t).Nonempty → t ∈ p ∧ l ≤ lh t
  nonempty : ∀ n, ∀ t ∈ p, l ≤ lh t → (labels H n t).Nonempty
  labels_sub : ∀ n, ∀ t ∈ p, l ≤ lh t → labels H n t ⊆ nums (lab p t)
  bigAt : ∀ n, ∀ t ∈ p, l ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) n₀ (labels H n t)
  big : ∀ n m, ∃ k, ∀ t ∈ p, k ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) m (labels H n t)
  right : ∀ n, ∀ i < n, ∃ k, ∀ t ∈ p, k ≤ lh t → zfNat (lh t) ∈ T →
    ∀ d ∈ labels H n t,
      D.Allowed Y (apply e (zfNat i)) (lh t) (nums (lab p t)) d

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Params M} {κ : ℕ → ℕ}
  {T Y p H K e : ZFSet.{u}} {l n₀ : ℕ}

/-- Almost all functions of the family miss the slalom of fixed values. -/
theorem Tame.exists_index_of_width (h : D.Tame T K) (hv : D.OneValid κ V) (hMV : M ⊆ V) (hT : T ∈ V)
    (hK : K ∈ V) : ∃ ξ ∈ aleph1In M, ∀ l ∈ aleph1In M, ξ ⊆ l →
      ∀ᶠ j : ℕ in Filter.atTop, Misses D.x l (D.fixedValues T K) (zfNat j) := by
  have hs : ∀ j, D.W j ≤ κ j := fun j ↦
    (Nat.le_mul_of_pos_left _ (Nat.succ_pos j)).trans (hv.le j)
  have := hv.avoiding _ ((h.slim hMV hT hK).mono hs)
  rwa [hv.aleph1] at this

/-- For countably many sequences of assignments the exceptions are bounded uniformly. -/
theorem exists_dominating_of_width (hv : D.OneValid κ V) (hMV : M ⊆ V) (hT : T ∈ V) (hK : K ∈ V)
    {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In M) (hKt : ∀ m : ℕ, D.Tame T (sec K (zfNat m)))
    (h : ∀ m : ℕ, ∀ l ∈ aleph1In M, δ ⊆ l →
      ∀ᶠ j : ℕ in Filter.atTop, Misses D.x l (D.fixedValues T (sec K (zfNat m))) (zfNat j)) :
    ∃ g ∈ V, ZFSet.IsFunc ZFSet.omega ZFSet.omega g ∧ ∀ l ∈ aleph1In M, δ ⊆ l →
      ∀ᶠ m : ℕ in Filter.atTop, ∀ b, ZFSet.pair (zfNat m) (zfNat b) ∈ g → ∀ j, b ≤ j →
        D.Free T (sec K (zfNat m)) l j := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hF := hMV D.full_mem
  have hE := hMV D.E_mem
  have hx := hMV D.family.mem
  have h1 := hMV (aleph1In_mem (M := M))
  have hR := definable_fixedValues (D := D) hMV hT
  let S := ZFSet.pairSep (fun m z ↦ ∃ K' ∈ V, (∀ y ∈ V, y ∈ K' ↔ ZFSet.pair m y ∈ K) ∧
    z ∈ D.fixedValues T K') ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hS : S ∈ V := pairSep_mem (by zfdef [hR]) hω (prod_mem hω hω)
  have hsec (m : ℕ) : sec K (zfNat m) ∈ V := sec_mem hK (nat_mem m)
  have hpart (m : ℕ) : part S (zfNat m) = D.fixedValues T (sec K (zfNat m)) := by
    refine ZFSet.ext fun z ↦ mem_part.trans ?_
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨-, _, -, _, -, he, K', hK', hKi, hz⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      convert hz
      refine ZFSet.ext fun y ↦ mem_sec.trans ⟨fun hy ↦ ?_, fun hy ↦ (hKi y (trans hK' hy)).mp hy⟩
      exact (hKi y (trans (hsec m) (mem_sec.mpr hy))).mpr hy
    · intro hz
      have hz' : z ∈ ZFSet.prod ZFSet.omega ZFSet.omega := fixedValues_sub hz
      exact ⟨hz', _, zfNat_mem_omega m, _, hz', rfl, _, hsec m, fun y _ ↦ mem_sec, hz⟩
  obtain ⟨g, hg, hgf, h'⟩ := hv.avoiding.exists_uniform (s' := D.W) (d := δ) hx hS hv.le
    (fun m ↦ hpart m ▸ (hKt m).slim hMV hT (hsec m))
    (fun m l hl hδl ↦ hpart m ▸ h m l (hv.aleph1 ▸ hl) hδl) (hMV (trans aleph1In_mem hδ))
  refine ⟨g, hg, hgf, fun l hl hδl ↦ (h' l (hv.aleph1.symm ▸ hl) hδl).mono fun m hm b hb j hj ↦ ?_⟩
  exact free_of_misses hl (hpart m ▸ hm b hb j hj)

/-- The assignments have few fixed values. -/
theorem OneMixable.tame (h : D.OneMixable T Y p l n₀ H e) (hp : D.IsTree p) (n : ℕ) :
    D.Tame T (single (sec H (zfNat n))) := by
  have key {i : ℕ} {t : ZFSet.{u}} (hne : (labels (single (sec H (zfNat n))) i t).Nonempty) :
      labels (single (sec H (zfNat n))) i t = labels H n t := by
    rw [labels_single] at hne ⊢
    obtain ⟨_, h0, _⟩ := hne
    exact Set.ext fun d ↦ (and_iff_right h0).trans mem_sec
  refine ⟨fun i t _ d hd ↦ ?_, fun i t _ hT hne ↦ ?_⟩
  · rw [key ⟨d, hd⟩] at hd
    obtain ⟨ht, hl⟩ := h.node n t ⟨d, hd⟩
    exact lt_of_lab hp.sub ht (h.labels_sub n t ht hl hd)
  · have hne' := hne
    rw [key hne] at hne' ⊢
    obtain ⟨ht, hl⟩ := h.node n t hne'
    exact (h.bigAt n t ht hl hT).card_fixed

/-- The starts of the blocks can be chosen in the model. -/
private theorem OneMixable.exists_starts (h : D.OneMixable T Y p l n₀ H e) (hMV : M ⊆ V)
    (hT : T ∈ V) (hY : Y ∈ V) (hp : D.IsTree p) (hpV : p ∈ V) (hH : H ∈ V) (he : e ∈ V)
    (hef : ZFSet.IsFunc ZFSet.omega (aleph1In M) e) {B g : ZFSet.{u}} (hB : B ∈ V)
    (hBi : ∀ n, ∃ k, n ≤ k ∧ zfNat k ∈ B) (hg : g ∈ V)
    (hgf : ZFSet.IsFunc ZFSet.omega ZFSet.omega g) :
    ∃ (ℓ : ℕ → ℕ) (L : ZFSet.{u}), Width V ℓ L ∧ StrictMono ℓ ∧ ℓ 0 = l ∧
      (∀ n, zfNat (ℓ (n + 1)) ∈ B) ∧ ∀ n, (∀ b, ZFSet.pair (zfNat (n + 1)) (zfNat b) ∈ g →
        b ≤ ℓ (n + 1)) ∧ ∀ t ∈ p, ℓ (n + 1) ≤ lh t → zfNat (lh t) ∈ T →
          D.BigAt (lh t) (n + 1) (labels H (n + 1) t) ∧
          ∀ i ≤ n, ∀ d ∈ labels H (n + 1) t,
            D.Allowed Y (apply e (zfNat i)) (lh t) (nums (lab p t)) d := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hE := hMV D.E_mem
  have hβ := hMV D.β_mem
  let R (n k : ZFSet.{u}) : Prop := (∀ b ∈ ZFSet.omega.{u}, ZFSet.pair n b ∈ g → b ⊆ k) ∧
    ∀ t ∈ p, k ⊆ dom t → dom t ∈ T → (∃ O ∈ V, ZFSet.pair (dom t) (ZFSet.pair n O) ∈ D.β ∧
      ∀ d ∈ ZFSet.omega.{u}, d ∈ O ↔ ZFSet.pair n (ZFSet.pair t d) ∈ H) ∧
      ∀ i ∈ n, ∀ α ∈ aleph1In M, ZFSet.pair i α ∈ e → ∀ d ∈ ZFSet.omega.{u},
        ZFSet.pair n (ZFSet.pair t d) ∈ H → D.AllowedOn Y p α t d
  have h1 := hMV (aleph1In_mem (M := M))
  have hR : Definable2 V R := by 
    unfold R AllowedOn
    zfdef [definable_snoc]
    exact snoc_mem_model
  have hap {i : ℕ} : ZFSet.pair (zfNat i) (apply e (zfNat i)) ∈ e ∧
      apply e (zfNat i) ∈ aleph1In M :=
    ⟨pair_apply_mem (isFunction_of_isFunc hef) ((dom_eq_of_isFunc hef).symm ▸ zfNat_mem_omega i),
      apply_mem_codomain hef (zfNat_mem_omega i)⟩
  have hRi (n k : ℕ) : R (zfNat n) (zfNat k) ↔ (∀ b, ZFSet.pair (zfNat n) (zfNat b) ∈ g → b ≤ k) ∧
      ∀ t ∈ p, k ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) n (labels H n t) ∧
        ∀ i < n, ∀ d ∈ labels H n t,
          D.Allowed Y (apply e (zfNat i)) (lh t) (nums (lab p t)) d := by
    refine and_congr ⟨fun h b hb ↦ zfNat_subset_iff.mp (h _ (zfNat_mem_omega b) hb),
      fun h b hb hbg ↦ ?_⟩ (forall₂_congr fun t ht ↦ ?_)
    · obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
      exact zfNat_subset_iff.mpr (h b hbg)
    rw [dom_eq (hp.seq ht), zfNat_subset_iff]
    have hal := @allowedOn_iff _ _ D Y p t (hp.seq ht)
    refine imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ and_congr ⟨?_, fun hb ↦ ?_⟩
      ⟨fun h' i hi d hd ↦ ?_, fun h' i hi α hα hiα d hd hdH ↦ ?_⟩
    · rintro ⟨O, -, hO, hOi⟩
      have : nums O = labels H n t := Set.ext fun d ↦ hOi _ (zfNat_mem_omega d)
      exact this ▸ ((D.mem_β _ _ _).mp hO).2
    · obtain ⟨ht', hl⟩ := h.node n t hb.nonempty
      have htV := trans hpV ht
      have hnV := nat_mem (V := V) n
      let O := ZFSet.sep (fun d ↦ ZFSet.pair (zfNat n) (ZFSet.pair t d) ∈ H) ZFSet.omega
      have hOi (d) (hd : d ∈ ZFSet.omega) : d ∈ O ↔ ZFSet.pair (zfNat n) (ZFSet.pair t d) ∈ H :=
        ZFSet.mem_sep.trans (and_iff_right hd)
      have hOn : nums O = labels H n t := Set.ext fun d ↦ hOi _ (zfNat_mem_omega d)
      refine ⟨O, sep_mem_of_definable (by zfdef) hω, (D.mem_β _ _ _).mpr ⟨fun z hz ↦ ?_,
        hOn ▸ hb⟩, hOi⟩
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hz).1
      exact zfNat_mem_iff.mpr (lt_of_lab hp.sub ht (h.labels_sub n t ht hl (ZFSet.mem_sep.mp hz).2))
    · exact hal.mp (h' _ (zfNat_mem_iff.mpr hi) _ hap.2 hap.1 _ (zfNat_mem_omega d) hd)
    · obtain ⟨i, hi', rfl⟩ := mem_zfNat_nat_iff.mp hi
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
      rw [(isFunction_of_isFunc hef).2 _ _ _ hiα hap.1]
      exact hal.mpr (h' i hi' d hdH)
  have hex (n m : ℕ) : ∃ k, m < k ∧ zfNat k ∈ B ∧ R (zfNat n) (zfNat k) := by
    obtain ⟨k₁, hk₁⟩ := h.big n n
    have hr : ∃ k₂, ∀ i < n, ∀ t ∈ p, k₂ ≤ lh t → zfNat (lh t) ∈ T →
        ∀ d ∈ labels H n t, D.Allowed Y (apply e (zfNat i)) (lh t) (nums (lab p t)) d := by
      choose! k hk using h.right n
      refine ⟨(Finset.range n).sup k, fun i hi t ht hkt ↦ hk i hi t ht ?_⟩
      exact (Finset.le_sup (Finset.mem_range.mpr hi)).trans hkt
    obtain ⟨k₂, hk₂⟩ := hr
    obtain ⟨b, hb⟩ := mem_omega_iff.mp (apply_mem_codomain hgf (zfNat_mem_omega n))
    have hbg := pair_apply_mem (isFunction_of_isFunc hgf)
      ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_omega.{u} n)
    rw [hb] at hbg
    obtain ⟨k, hk, hkB⟩ := hBi (max (m + 1) (max b (max k₁ k₂)))
    refine ⟨k, by omega, hkB, (hRi n k).mpr ⟨fun b' hb' ↦ ?_, fun t ht hkt hT ↦
      ⟨hk₁ t ht (by omega) hT, fun i hi ↦ hk₂ i hi t ht (by omega) hT⟩⟩⟩
    rw [zfNat_injective ((isFunction_of_isFunc hgf).2 _ _ _ hb' hbg)]
    omega
  obtain ⟨f, hf, hff, hf0, hfs⟩ := exists_sequence_of_definable hω (zfNat_mem_omega l)
    (R := fun n x y ↦ x ∈ y ∧ y ∈ B ∧ R (insert n n) y) (by zfdef [hR]) fun n hn x hx ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hx
      obtain ⟨k, hk, hkB, h⟩ := hex (n + 1) m
      exact ⟨_, zfNat_mem_omega k, zfNat_mem_iff.mpr hk, hkB, h⟩
  have hfm (n : ℕ) := mem_omega_iff.mp (apply_mem_codomain hff (zfNat_mem_omega n))
  choose ℓ hℓ using hfm
  have hstep (n : ℕ) : ℓ n < ℓ (n + 1) ∧ zfNat (ℓ (n + 1)) ∈ B ∧
      R (zfNat (n + 1)) (zfNat (ℓ (n + 1))) := by
    have := hfs _ (zfNat_mem_omega n)
    rw [show insert (zfNat.{u} n) (zfNat n) = zfNat (n + 1) from rfl, hℓ, hℓ,
      zfNat_mem_iff] at this
    exact this
  refine ⟨ℓ, f, ⟨hf, hff, fun n ↦ ?_⟩, strictMono_nat_of_lt_succ fun n ↦ (hstep n).1, ?_,
    fun n ↦ (hstep n).2.1, fun n ↦ ?_⟩
  · rw [← hℓ]
    exact pair_apply_mem (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n)
  · exact zfNat_injective ((hℓ 0).symm.trans hf0)
  · obtain ⟨h1, h2⟩ := (hRi _ _).mp (hstep n).2.2
    exact ⟨h1, fun t ht hl hT ↦ ⟨(h2 t ht hl hT).1, fun i hi ↦ (h2 t ht hl hT).2 i (by omega)⟩⟩

/-- **Mixing.** Restricting the labels by the assignments in longer and longer blocks of levels
gives a condition. -/
theorem OneMixable.exists_mix (h : D.OneMixable T Y p l n₀ H e) (hv : D.OneValid κ V) (hMV : M ⊆ V)
    (hT : T ∈ V) (hY : Y ∈ V) (hpc : D.OneSided T Y p) (hpV : p ∈ V) (hH : H ∈ V) (he : e ∈ V)
    (hef : ZFSet.IsFunc ZFSet.omega (aleph1In M) e) {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In M)
    (heδ : ∀ α ∈ δ, ∃ i : ℕ, apply e (zfNat i) = α)
    (hm : ∀ n : ℕ, ∀ α ∈ aleph1In M, δ ⊆ α → ∀ᶠ j : ℕ in Filter.atTop,
      Misses D.x α (D.fixedValues T (single (sec H (zfNat n)))) (zfNat j)) {B : ZFSet.{u}}
    (hB : B ∈ V) (hBi : ∀ n, ∃ k, n ≤ k ∧ zfNat k ∈ B) :
    ∃ q ∈ V, D.OneSided T Y q ∧ q ⊆ p ∧ (∀ t ∈ p, lh t ≤ l → t ∈ q) ∧
      (∀ t ∈ q, l ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) n₀ (nums (lab q t))) ∧
      ∃ ℓ : ℕ → ℕ, StrictMono ℓ ∧ ℓ 0 = l ∧ (∀ n, zfNat (ℓ (n + 1)) ∈ B) ∧
        ∀ n, ∀ t ∈ q, ℓ n ≤ lh t → lh t < ℓ (n + 1) → nums (lab q t) = labels H n t := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hp := hpc.tree
  -- A function bounding the exceptions.
  let K := ZFSet.pairSep (fun n z ↦ ∃ y ∈ ran H, z = ZFSet.pair ∅ y ∧ ZFSet.pair n y ∈ H)
    ZFSet.omega (ZFSet.prod {∅} (ran H))
  have h0 : (∅ : ZFSet.{u}) ∈ V := empty_mem V
  have hs0 : ({∅} : ZFSet.{u}) ∈ V := singleton_empty_mem
  have hrH := ran_mem hH
  have hK : K ∈ V := pairSep_mem (by zfdef) hω (prod_mem hs0 hrH)
  have hKs (n : ℕ) : sec K (zfNat n) = single (sec H (zfNat n)) := by
    refine ZFSet.ext fun z ↦ mem_sec.trans ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨_, -, _, -, he, y, hy, rfl, h⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, mem_sec.mpr h⟩
    · obtain ⟨o, ho, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain rfl := ZFSet.mem_singleton.mp ho
      have hy := mem_sec.mp hy
      have hyr := mem_ran.mpr ⟨_, hy⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _,
        ZFSet.pair_mem_prod.mpr ⟨ho, hyr⟩, rfl, y, hyr, rfl, hy⟩
  obtain ⟨g, hg, hgf, hgd⟩ := exists_dominating_of_width hv hMV hT hK hδ
    (fun n ↦ hKs n ▸ h.tame hp n) (fun n ↦ hKs n ▸ hm n)
  obtain ⟨ℓ, L, hL, hℓ, hℓ0, hℓB, hℓs⟩ := h.exists_starts hMV hT hY hp hpV hH he hef hB hBi hg hgf
  have hLV := hL.mem
  have hlV := nat_mem (V := V) l
  -- The tree restricted by the assignments.
  let A := ZFSet.pairSep (fun t d ↦ dom t ∈ zfNat l ∨ ∃ n ∈ ZFSet.omega.{u},
    ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u}, ZFSet.pair n a ∈ L ∧
      ZFSet.pair (insert n n) b ∈ L ∧ a ⊆ dom t ∧ dom t ∈ b ∧
        ZFSet.pair n (ZFSet.pair t d) ∈ H) p ZFSet.omega
  have hA : A ∈ V := pairSep_mem (by zfdef) hpV hω
  have hAl {t : ZFSet.{u}} (ht : t ∈ p) (hl : lh t < l) (d : ℕ) : ZFSet.pair t (zfNat d) ∈ A :=
    ZFSet.mem_pairSep.mpr ⟨t, ht, _, zfNat_mem_omega d, rfl, .inl (by
      rw [dom_eq (hp.seq ht)]; exact zfNat_mem_iff.mpr hl)⟩
  have hAn {t : ZFSet.{u}} (ht : t ∈ p) {n : ℕ} (hn : ℓ n ≤ lh t) (hn' : lh t < ℓ (n + 1)) (d : ℕ) :
      ZFSet.pair t (zfNat d) ∈ A ↔ d ∈ labels H n t := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun hd ↦ ⟨t, ht, _, zfNat_mem_omega d, rfl, .inr
      ⟨_, zfNat_mem_omega n, _, zfNat_mem_omega _, _, zfNat_mem_omega _, hL.val n, hL.val (n + 1),
        ?_, ?_, hd⟩⟩⟩
    · rintro ⟨_, -, _, -, he, hd⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [dom_eq (hp.seq ht)] at hd
      rcases hd with hd | ⟨k, hk, a, -, b, -, hka, hkb, hat, htb, hd⟩
      · have := zfNat_mem_iff.mp hd
        have := hℓ.monotone (Nat.zero_le n)
        omega
      · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
        obtain rfl := hL.eq hka
        obtain rfl := hL.eq (n := k + 1) hkb
        have h1 := block_le hℓ (zfNat_subset_iff.mp hat) hn'
        have h2 := block_le hℓ hn (zfNat_mem_iff.mp htb)
        obtain rfl := le_antisymm h1 h2
        exact hd
    · rw [dom_eq (hp.seq ht)]; exact zfNat_subset_iff.mpr hn
    · rw [dom_eq (hp.seq ht)]; exact zfNat_mem_iff.mpr hn'
  have hln {n : ℕ} {t : ZFSet.{u}} (hn : ℓ n ≤ lh t) : l ≤ lh t :=
    (hℓ0 ▸ hℓ.monotone (Nat.zero_le n)).trans hn
  let q := CreatureQSet.prune p A
  have hq : D.IsTree q := hp.prune fun t ht ↦ by
    by_cases hl : lh t < l
    · obtain ⟨d, hd⟩ := hp.next t ht
      exact ⟨d, hd, hAl ht hl d⟩
    · obtain ⟨n, hn, hn'⟩ := exists_block hℓ (j := lh t) (by omega)
      obtain ⟨d, hd⟩ := h.nonempty n t ht (hln hn)
      exact ⟨d, mem_nums_lab.mp (h.labels_sub n t ht (hln hn) hd), (hAn ht hn hn' d).mpr hd⟩
  have hlab {n : ℕ} {t : ZFSet.{u}} (ht : t ∈ q) (hn : ℓ n ≤ lh t) (hn' : lh t < ℓ (n + 1)) :
      nums (lab q t) = labels H n t := Set.ext fun d ↦ by
    have htp := prune_sub ht
    refine (mem_lab_prune hp ht).trans ⟨fun hd ↦ (hAn htp hn hn' d).mp hd.2, fun hd ↦
      ⟨h.labels_sub n t htp (hln hn) hd, (hAn htp hn hn' d).mpr hd⟩⟩
  have hbl {t : ZFSet.{u}} (hl : l ≤ lh t) := exists_block hℓ (j := lh t) (by omega)
  have hright (α : ZFSet.{u}) (hα : α ∈ aleph1In M) : ∃ k, ∀ t ∈ q, k ≤ lh t → zfNat (lh t) ∈ T →
      (∃ d ∈ nums (lab p t), D.Right Y α (lh t) d) →
        ∃ d : ℕ, snoc t (zfNat d) ∈ q ∧ D.Right Y α (lh t) d := by
    have hlate {k : ℕ} {t : ZFSet.{u}} (hl : ℓ (k + 1) ≤ lh t) :
        ∃ n, k ≤ n ∧ ℓ (n + 1) ≤ lh t ∧ lh t < ℓ (n + 1 + 1) := by
      obtain ⟨n, hn, hn'⟩ := hbl (hln hl)
      have := block_le hℓ hl hn'
      obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
      exact ⟨n, by omega, hn, hn'⟩
    by_cases hαδ : α ∈ δ
    · obtain ⟨i, hi⟩ := heδ α hαδ
      refine ⟨ℓ (i + 1), fun t ht hl hT hex ↦ ?_⟩
      obtain ⟨n, hin, hn, hn'⟩ := hlate hl
      have htp := prune_sub ht
      obtain ⟨d, hd⟩ := h.nonempty (n + 1) t htp (hln hn)
      refine ⟨d, mem_nums_lab.mp (hlab ht hn hn' ▸ hd), ?_⟩
      exact hi ▸ ((hℓs n).2 t htp hn hT).2 i hin d hd (hi.symm ▸ hex)
    · have hs : δ ⊆ α := by
        have hoα := isOrdinal_aleph1In.mem hα
        have hoδ := isOrdinal_aleph1In.mem hδ
        rcases hoδ.mem_trichotomous hoα with h | h | h
        exacts [hoα.isTransitive.subset_of_mem h, h ▸ fun _ h ↦ h, absurd h hαδ]
      obtain ⟨m, hm'⟩ := Filter.eventually_atTop.mp (hgd α hα hs)
      refine ⟨ℓ (m + 1), fun t ht hl hT _ ↦ ?_⟩
      obtain ⟨n, hmn, hn, hn'⟩ := hlate hl
      have htp := prune_sub ht
      obtain ⟨b, hb⟩ := mem_omega_iff.mp (apply_mem_codomain hgf (zfNat_mem_omega (n + 1)))
      have hbg := pair_apply_mem (isFunction_of_isFunc hgf)
        ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_omega.{u} (n + 1))
      rw [hb] at hbg
      have hf := hm' (n + 1) (by omega) b hbg (lh t) (((hℓs n).1 b hbg).trans hn) hT 0
        (Nat.zero_le _) t (hp.sub htp) rfl
      have hlh : labels (sec K (zfNat (n + 1))) 0 t = labels H (n + 1) t := by
        rw [hKs, labels_single]
        exact Set.ext fun d ↦ (and_iff_right rfl).trans mem_sec
      rw [hlh] at hf
      obtain ⟨d, hd, hr⟩ := exists_right_of_not_fixes (hf (h.nonempty (n + 1) t htp (hln hn)))
      exact ⟨d, mem_nums_lab.mp (hlab ht hn hn' ▸ hd), hr⟩
  refine ⟨q, prune_mem hpV hA, ⟨hq.sub, hq.ne, hq.down, hq.next, fun m ↦ ?_,
    fun α hα hαY ↦ ?_, fun hTu α hα hαY k ↦ ?_⟩, prune_sub, ?_, fun t ht hl hT ↦ ?_,
    ℓ, hℓ, hℓ0, hℓB, fun n t ht hn hn' ↦ hlab ht hn hn'⟩
  · refine ⟨ℓ (m + 1), fun t ht hl hT ↦ ?_⟩
    obtain ⟨n, hn, hn'⟩ := hbl (hln hl)
    have hmn := block_le hℓ hl hn'
    obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    rw [hlab ht hn hn']
    exact ((hℓs n).2 t (prune_sub ht) hn hT).1.mono (by omega)
  · obtain ⟨i, hi⟩ := hright α hα
    obtain ⟨k, hk⟩ := hpc.inside α hα hαY
    refine ⟨max k i, fun t ht hl hjT ↦ ?_⟩
    obtain ⟨d, hd, hr⟩ := hk t (prune_sub ht) (by omega) hjT
    exact hi t ht (by omega) hjT ⟨d, mem_nums_lab.mpr hd, hr⟩
  · obtain ⟨i, hi⟩ := hright α hα
    obtain ⟨k', hk'⟩ := hpc.outside hTu α hα hαY (max k i)
    refine ⟨k', fun t ht htl ↦ ?_⟩
    obtain ⟨s, hs, hst, h1, h2, h3, d, hd, hr⟩ := hk' t (prune_sub ht) htl
    have hsq := hq.down t ht s (hp.seq hs) hst
    exact ⟨s, hsq, hst, by omega, h2, h3, hi s hsq (by omega) h3 ⟨d, mem_nums_lab.mpr hd, hr⟩⟩
  · refine hp.induction (fun _ ↦ hq.ne) fun t ht d hd ih hl ↦ ?_
    rw [lh_snoc (hp.seq ht)] at hl
    exact (snoc_mem_prune hp (ih (by omega))).mpr ⟨hd, hAl ht (by omega) d⟩
  · obtain ⟨n, hn, hn'⟩ := hbl hl
    rw [hlab ht hn hn']
    exact h.bigAt n t (prune_sub ht) hl hT

end Params

end TopologyByExample.Forcing.CreatureQSet
