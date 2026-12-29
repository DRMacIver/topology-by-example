/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Enumerate
public import TopologyByExample.Forcing.PointKept.Fix
public import TopologyByExample.Forcing.PointKept.Patch
import TopologyByExample.Forcing.Arithmetic.Submodel
import TopologyByExample.Forcing.MeasuredModel.Family

/-!
# Uniform thresholds

For almost all members of a sequence of conditions in the submodel the point is not heavy. One
function in the model bounds, for almost all sequences of the submodel, the places at which the
value of a given function of the family is fixed by a choice of labels.

This file was written by Claude (Anthropic's AI model) and revised by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PointKept

open TransitiveModel PartitionForcing PartitionForcing.Different CreatureQSet CreatureQSet.Params
open MeasuredQSet RandomGuess PartitionTight Encodable ProperIteration Filter

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y H θ N s f : ZFSet.{u}} {l : ℕ → ℕ} {ℓ : ℕ → ℕ} {S F : ℕ → ZFSet.{u}}

/-- The labels of the successors of a node of the condition `S`, which decides the tables in `F`. -/
noncomputable def labs (l : ℕ → ℕ) (c : ℕ) (S F : ZFSet.{u}) : List ℕ → Finset ℕ :=
  succs (fixTree l c (fun t ↦ node t ∈ S) (codesAt S F))

/-- The strings which belong to the lists decided at the nodes. -/
def rds (l : ℕ → ℕ) (c : ℕ) (S F : ZFSet.{u}) : ℕ → List ℕ → Set Str :=
  strs (fixCodes l c (fun t ↦ node t ∈ S) (codesAt S F))

/-- The levels at which the lists are decided. -/
noncomputable def levs (l : ℕ → ℕ) (c : ℕ) (S F : ZFSet.{u}) : ℕ → ℕ :=
  lev (fixTree l c (fun t ↦ node t ∈ S) (codesAt S F))
    (fixCodes l c (fun t ↦ node t ∈ S) (codesAt S F))

/-- The point is not heavy from the place `L` on. -/
def Light (l : ℕ → ℕ) (c : ℕ) (x : ℕ → Bool) (S F : ZFSet.{u}) (L : ℕ) : Prop :=
  ∀ j ≥ L, ¬ Heavy (labs l c S F) (rds l c S F) (levs l c S F) j j (seg x (l j))

/-- The points which are fixed by the choices of labels at the level `j`. -/
noncomputable def fixSet (D : Params M) (T : ZFSet.{u}) (l : ℕ → ℕ) (c : ℕ) (S F : ZFSet.{u})
    (j : ℕ) : Set ℕ :=
  FixedOf (BigIn D T) (fixedPts D T) (labs l c S F) (rds l c S F) (levs l c S F) j

/-- The points which are fixed at the level `j` by the choices for the first members of a
sequence. -/
def slalom (D : Params M) (T : ZFSet.{u}) (l : ℕ → ℕ) (c : ℕ) (S F : ℕ → ZFSet.{u}) (j : ℕ) :
    Set ℕ := {p | ∃ L ≤ j, p ∈ fixSet D T l c (S L) (F L) j}

/-- The slalom of the part with index `k` of a sequence. -/
def partSlalom (D : Params M) (T : ZFSet.{u}) (l : ℕ → ℕ) (S F : ℕ → ZFSet.{u}) (k j : ℕ) : Set ℕ :=
  {p | ∃ L ≤ j, p ∈ fixSet D T l k.unpair.2 (S (Nat.pair k L)) (F (Nat.pair k L)) j}

/-- A width small enough to combine the first `j + 1` slaloms at place `j`. -/
noncomputable def smallWidth (D : Params M) (j : ℕ) : ℕ := D.guardWidth j / (j + 1)

namespace Setting

variable (h : Setting D V T Y H θ N l)

include h

/-- **A sequence in the submodel, with numbers `cs i`, gives a sequence of trees.** -/
theorem readsSeq (hs : IsSeq (D.conds V T Y) H H s ℓ S F) (hsN : s ∈ N) {cs : ℕ → ℕ}
    (hc : Primrec cs) : ReadsSeq (reals N) l (fun i ↦ labs l (cs i) (S i) (F i))
      (fun i ↦ rds l (cs i) (S i) (F i)) (fun i ↦ levs l (cs i) (S i) (F i))
      (fun i ↦ readWidth (cs i) (cs i)) :=
  readsSeq_fix (Ts := fun i t ↦ node t ∈ S i) (As := fun i ↦ codesAt (S i) (F i))
    h.model.arithClosed h.ar (hs.ar_tree h.model hsN h.env.C h.env.H)
    (hs.ar_codes h.model hsN h.env.C h.env.H h.env.H) hc

/-- The fixed points are arithmetical. -/
theorem ar_fixSet (hs : IsSeq (D.conds V T Y) H H s ℓ S F) (hsN : s ∈ N) {cs : ℕ → ℕ}
    (hc : Primrec cs) : Ar (reals N) fun p : ℕ × ℕ × ℕ ↦
      p.2.2 ∈ fixSet D T l (cs p.1) (S p.1) (F p.1) p.2.1 :=
  (h.readsSeq hs hsN hc).ar_fixedOf h.model.arithClosed (ar_bigIn h.model h.large h.env)
    (ar_fixedPts h.model h.env h.x_mem)

/-- **For almost all members of a sequence in the submodel the point is not heavy.** -/
theorem eventually_light (hs : IsSeq (D.conds V T Y) H H s ℓ S F) (hsN : s ∈ N) (c : ℕ)
    {x : ℕ → Bool} (hx : Covers (reals N) l x) : ∀ᶠ L in atTop, Light l c x (S L) (F L) L :=
  (h.readsSeq hs hsN (cs := fun _ ↦ c) (.const c)).eventually_not_heavy h.model.arithClosed
    (narrow_readWidth c c) hx (MeasuredModel.ar_isTest_of h.model.arithClosed h.ar)

/-- Counting only earlier heavy strings gives an eventual bound independent of `c`. -/
theorem eventually_encard_slalom_le (hs : IsSeq (D.conds V T Y) H H s ℓ S F) (hsN : s ∈ N)
    (c : ℕ) : ∀ᶠ j in atTop, (slalom D T l c S F j).encard ≤ fixedWidth nodes D.sys.fix j :=
  eventually_encard_fixedAt_prior_le (B := BigIn D T) (F := fixedPts D T) (fx := D.sys.fix)
    (h.readsSeq hs hsN (cs := fun _ ↦ c) (.const c)).reads (narrow_readWidth c c)
    (fun _ _ hO ↦ encard_fixedPts_le hO)
    (fun L ↦ cut (BigIn D T) (labs l c (S L) (F L)) (rds l c (S L) (F L)) (levs l c (S L) (F L)))

/-- Each sequence eventually fits its share of the width used for validity. -/
theorem eventually_small (hs : IsSeq (D.conds V T Y) H H s ℓ S F) (hsN : s ∈ N) (c : ℕ) :
    ∀ᶠ j in atTop, (slalom D T l c S F j).encard ≤ smallWidth D j := by
  filter_upwards [h.eventually_encard_slalom_le hs hsN c, D.eventually_fixed_le_guardWidth h.narrow]
    with j h₁ h₂
  exact h₁.trans (Nat.cast_le.mpr h₂)

/-- The functions whose index is not in the submodel avoid the slalom of a sequence. -/
theorem eventually_avoids_slalom (hs : IsSeq (D.conds V T Y) H H s ℓ S F) (hsN : s ∈ N) (c : ℕ) :
    ∀ α ∈ aleph1In M, α ∉ N → ∀ᶠ j in atTop, D.pt α j ∉ slalom D T l c S F j := by
  have h𝒩 := h.model.arithClosed
  obtain ⟨Q, hQ, hQf⟩ : ∃ Q : ℕ × ℕ × ℕ → Prop, Ar (reals N) Q ∧ ∀ L j p,
    p ∈ fixSet D T l c (S L) (F L) j ↔ Q (L, j, p) :=
      ⟨_, h.ar_fixSet hs hsN (cs := fun _ ↦ c) (.const c), fun _ _ _ ↦ Iff.rfl⟩
  refine eventually_avoids h.model h.valid h.env.Ω h.x_mem ?_ ?_
  · simp only [slalom, Set.mem_ofPred_eq, hQf]
    arith h𝒩 [hQ]
  · filter_upwards [h.eventually_small hs hsN c] with j hj
    exact hj.trans (Nat.cast_le.mpr (Nat.div_le_self _ _))

/-- The slaloms of the parts of a sequence are arithmetical, and so is the condition that they are
small. -/
theorem ar_partSlalom (hf : IsSeq (D.conds V T Y) H H f ℓ S F) (hfN : f ∈ N) :
    (Ar (reals N) fun p : ℕ × ℕ × ℕ ↦ p.2.2 ∈ partSlalom D T l S F p.1 p.2.1) ∧
      Ar (reals N) fun p : ℕ × ℕ ↦ (partSlalom D T l S F p.1 p.2).encard ≤ smallWidth D p.2 := by
  have h𝒩 := h.model.arithClosed
  have hc : Primrec fun i : ℕ ↦ i.unpair.1.unpair.2 :=
    Primrec.snd.comp (Primrec.unpair.comp (Primrec.fst.comp Primrec.unpair))
  have h1 : Ar (reals N) fun p : ℕ × ℕ × ℕ ↦ p.2.2 ∈ partSlalom D T l S F p.1 p.2.1 := by
    obtain ⟨Q, hQ, hQf⟩ : ∃ Q : ℕ × ℕ × ℕ → Prop, Ar (reals N) Q ∧ ∀ i j p,
      p ∈ fixSet D T l i.unpair.1.unpair.2 (S i) (F i) j ↔ Q (i, j, p) :=
        ⟨_, h.ar_fixSet hf hfN hc, fun _ _ _ ↦ Iff.rfl⟩
    have : Ar (reals N) fun p : ℕ × ℕ × ℕ ↦ ∃ L ≤ p.2.1, Q (Nat.pair p.1 L, p.2.1, p.2.2) := by
      arith h𝒩 [hQ, Primrec₂.natPair]
    refine this.of_iff fun p ↦ exists_congr fun L ↦ and_congr_right fun _ ↦ ?_
    rw [← hQf, Nat.unpair_pair]
  refine ⟨h1, ?_⟩
  have ht : Primrec (smallWidth D) := Primrec.nat_div.comp D.primrec_guardWidth .succ
  obtain ⟨Q, hQ, hQf⟩ : ∃ Q : ℕ × ℕ × ℕ → Prop, Ar (reals N) Q ∧ ∀ k j p,
    p ∈ partSlalom D T l S F k j ↔ Q (k, j, p) := ⟨_, h1, fun _ _ _ ↦ Iff.rfl⟩
  have : Ar (reals N) fun p : ℕ × ℕ ↦ ∀ q : List ℕ,
      (∀ a b : ℕ, a < b → b < q.length → q[a]? ≠ q[b]?) → (∀ s : ℕ, s ∈ q → Q (p.1, p.2, s)) →
        q.length ≤ smallWidth D p.2 := by
    arith h𝒩 [hQ, ht]
  refine this.of_iff fun p ↦ ?_
  rw [encard_le_iff_lists]
  simp only [List.nodup_iff_getElem?_ne_getElem?, hQf]

/-- The part of the first uncountable ordinal in the submodel is an initial segment. -/
theorem inter_subset_iff {α : ZFSet.{u}} (hα : α ∈ aleph1In M) :
    N ∩ aleph1In M ⊆ α ↔ α ∉ N := by
  have ho := isOrdinal_aleph1In (M := M)
  constructor
  · exact fun h1 h2 ↦ ZFSet.mem_irrefl _ (h1 (ZFSet.mem_inter.mpr ⟨h2, hα⟩))
  · intro h1 β hβ
    obtain ⟨hβN, hβ⟩ := ZFSet.mem_inter.mp hβ
    rcases (ho.mem hβ).mem_trichotomous (ho.mem hα) with h2 | h2 | h2
    · exact h2
    · exact (h1 (h2 ▸ hβN)).elim
    · exact (h1 (h.model.model.countable_subset hβN (isCountableIn_of_mem_aleph1In
        (h.valid.aleph1.symm ▸ hβ)) h2)).elim

/-- **A uniform threshold.** One function in a larger submodel bounds, for almost all parts of the
sequence of all sequences of the submodel, the places at which a function of the family belongs to
the slalom. -/
theorem exists_threshold (hf : IsSeq (D.conds V T Y) H H f ℓ S F) (hfV : f ∈ V)
    (hpart : ∀ k, ∃ s ∈ N, ∃ ℓ' S' F', IsSeq (D.conds V T Y) H H s ℓ' S' F' ∧
      IsPart ℓ S F k ℓ' S' F') {xs : List ZFSet.{u}} (hxs : ∀ x ∈ xs, x ∈ V) :
    ∃ θ' N', Setting D V T Y H θ' N' l ∧ f ∈ N' ∧ (∀ x ∈ xs, x ∈ N') ∧
      ∃ γ : ℕ → ℕ, (Ar (reals N') fun p : ℕ × ℕ ↦ γ p.1 = p.2) ∧
        ∀ α ∈ aleph1In M, α ∉ N → ∀ᶠ k in atTop, ∀ j ≥ γ k, ∀ L ≤ j,
          D.pt α j ∉ fixSet D T l k.unpair.2 (S (Nat.pair k L)) (F (Nat.pair k L)) j := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hW (k : ℕ) : ∃ s ∈ N, ∃ ℓ' S' F', IsSeq (D.conds V T Y) H H s ℓ' S' F' ∧
      partSlalom D T l S F k = slalom D T l k.unpair.2 S' F' := by
    obtain ⟨s, hs, ℓ', S', F', h1, h2⟩ := hpart k
    refine ⟨s, hs, ℓ', S', F', h1, funext fun j ↦ Set.ext fun p ↦ exists_congr fun L ↦ ?_⟩
    rw [(h2 L).2.1, (h2 L).2.2]
  obtain ⟨θ₁, N₁, h₁, hx₁⟩ := h.exists_larger (xs := [f]) (by simpa using hfV)
  have hfN₁ : f ∈ N₁ := hx₁ f (by simp)
  have h𝒩₁ := h₁.model.arithClosed
  obtain ⟨hWA, hSm⟩ := h₁.ar_partSlalom hf hfN₁
  -- The slaloms, truncated to a small width.
  let U (k j : ℕ) : Set ℕ :=
    {p | (partSlalom D T l S F k j).encard ≤ smallWidth D j ∧ p ∈ partSlalom D T l S F k j}
  obtain ⟨φ, hφ, hφi⟩ := exists_rel_model h₁.model (R := fun k j p ↦ p ∈ U k j)
    (.and h𝒩₁ (hSm.comp h𝒩₁ (f := fun p : ℕ × ℕ × ℕ ↦ (p.1, p.2.1)) (by arith h𝒩₁)) hWA)
  have hφV := h₁.model.model.trans hφ
  let Z := ZFSet.sep (fun z ↦ z ∈ φ) (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hZ : Z ∈ V := sep_mem_of_definable (by zfdef) (prod_mem hω (prod_mem hω hω))
  have hZi (k j p : ℕ) : ZFSet.pair (zfNat j) (zfNat p) ∈ part Z (zfNat k) ↔ p ∈ U k j := by
    rw [mem_part, ZFSet.mem_sep, hφi]
    exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, zfNat_mem_omega p⟩,
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, ZFSet.pair_mem_prod.mpr
        ⟨zfNat_mem_omega j, zfNat_mem_omega p⟩⟩, h⟩⟩
  have hslim (k : ℕ) : Slim V ZFSet.omega (smallWidth D) (part Z (zfNat k)) := by
    refine ⟨part_mem hZ (trans hω (zfNat_mem_omega k)), fun z hz ↦ (mem_part.mp hz).1, fun j ↦ ?_⟩
    have h1 : slice (part Z (zfNat k)) j ⊆ zfNat '' U k j := fun z hz ↦ by
      obtain ⟨p, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (mem_part.mp hz).1).2
      exact ⟨p, (hZi k j p).mp hz, rfl⟩
    refine (Set.encard_le_encard h1).trans ((Set.encard_image_le _ _).trans ?_)
    by_cases h2 : (partSlalom D T l S F k j).encard ≤ smallWidth D j
    · exact (Set.encard_le_encard (fun p (hp : p ∈ U k j) ↦ hp.2)).trans h2
    · have : U k j = ∅ := Set.eq_empty_of_forall_notMem fun p hp ↦ h2 hp.1
      simp [this]
  have hNV : N ∈ V := h.model.model.elem.1
  have hΩ : aleph1In M ∈ V := h.env_mem.Ω
  have hmiss {k j : ℕ} {α : ZFSet.{u}} (hα : α ∈ aleph1In M) :
      CreatureQSet.Misses D.x α (part Z (zfNat k)) (zfNat j) ↔ D.pt α j ∉ U k j := by
    rw [← hZi]
    constructor
    · exact fun h ↦ h _ ((pair_mem_x hα).mpr rfl)
    · intro h a ha
      rwa [(pair_mem_x hα).mp ha]
  obtain ⟨g, hg, hgf, hgd⟩ := h.valid.avoiding.exists_uniform (s' := smallWidth D)
    (d := N ∩ aleph1In M) (h.model.model.trans h.x_mem) hZ
    (fun j ↦ Nat.mul_div_le _ _) hslim (fun k α hα hd ↦ by
      rw [h.valid.aleph1] at hα
      obtain ⟨s, hs, ℓ', S', F', h1, h2⟩ := hW k
      filter_upwards [h.eventually_avoids_slalom h1 hs k.unpair.2 α hα
        ((h.inter_subset_iff hα).mp hd)] with j hj
      exact (hmiss hα).mpr fun h3 ↦ hj (h2 ▸ h3.2)) (inter_mem hNV hΩ)
  have hgv (k : ℕ) : ∃ v : ℕ, ZFSet.pair (zfNat k) (zfNat v) ∈ g := by
    obtain ⟨y, hy, -⟩ := hgf.2 _ (zfNat_mem_omega k)
    obtain ⟨v, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hgf.1 hy)).2
    exact ⟨v, hy⟩
  choose γ hγ using hgv
  have hγi (k v : ℕ) : ZFSet.pair (zfNat k) (zfNat v) ∈ g ↔ γ k = v :=
    ⟨fun h ↦ zfNat_injective ((isFunction_of_isFunc hgf).2 _ _ _ (hγ k) h), fun h ↦ h ▸ hγ k⟩
  -- The larger submodel, in which the thresholds are increased until the slaloms are small.
  obtain ⟨θ₂, N₂, h₂, hx₂⟩ := h.exists_larger (xs := f :: g :: xs)
    (by simpa only [List.forall_mem_cons] using ⟨hfV, hg, hxs⟩)
  simp only [List.forall_mem_cons] at hx₂
  obtain ⟨hfN₂, hgN₂, hxN₂⟩ := hx₂
  have h𝒩₂ := h₂.model.arithClosed
  obtain ⟨-, hSm₂⟩ := h₂.ar_partSlalom hf hfN₂
  have hγA : Ar (reals N₂) fun p : ℕ × ℕ ↦ γ p.1 = p.2 :=
    (ar_pair_mem h₂.model hgN₂).of_iff fun p ↦ hγi p.1 p.2
  let R (k m : ℕ) : Prop := γ k ≤ m ∧ ∀ j ≥ m, (partSlalom D T l S F k j).encard ≤ smallWidth D j
  have hR (k : ℕ) : ∃ m, R k m := by
    obtain ⟨s, hs, ℓ', S', F', h1, h2⟩ := hW k
    obtain ⟨m, hm⟩ := eventually_atTop.mp (h.eventually_small h1 hs k.unpair.2)
    exact ⟨max (γ k) m, le_max_left _ _, fun j hj ↦ h2 ▸ hm j ((le_max_right _ _).trans hj)⟩
  have hRA : Ar (reals N₂) fun p : ℕ × ℕ ↦ R p.1 p.2 := by
    obtain ⟨G, hG, hGg⟩ : ∃ G : ℕ × ℕ → Prop, Ar (reals N₂) G ∧ ∀ k v, γ k = v ↔ G (k, v) :=
      ⟨_, hγA, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨Q, hQ, hQs⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals N₂) Q ∧ ∀ k j,
      (partSlalom D T l S F k j).encard ≤ smallWidth D j ↔ Q (k, j) := ⟨_, hSm₂, fun _ _ ↦ Iff.rfl⟩
    have : Ar (reals N₂) fun p : ℕ × ℕ ↦ (∃ v ≤ p.2, G (p.1, v)) ∧ ∀ j ≥ p.2, Q (p.1, j) := by
      arith h𝒩₂ [hG, hQ]
    refine this.of_iff fun p ↦ ?_
    simp only [R, ← hGg, hQs]
    exact and_congr_left fun _ ↦ ⟨fun ⟨v, hv, he⟩ ↦ he ▸ hv, fun hv ↦ ⟨_, hv, rfl⟩⟩
  classical
  refine ⟨θ₂, N₂, h₂, hfN₂, hxN₂, fun k ↦ Nat.find (hR k), ?_, fun α hα hαN ↦ ?_⟩
  · obtain ⟨Q, hQ, hQs⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals N₂) Q ∧ ∀ k m, R k m ↔ Q (k, m) :=
      ⟨_, hRA, fun _ _ ↦ Iff.rfl⟩
    have : Ar (reals N₂) fun p : ℕ × ℕ ↦ Q (p.1, p.2) ∧ ∀ m, m < p.2 → ¬ Q (p.1, m) := by
      arith h𝒩₂ [hQ]
    refine this.of_iff fun p ↦ ?_
    simp only [Nat.find_eq_iff, hQs]
  · filter_upwards [hgd α (h.valid.aleph1.symm ▸ hα) ((h.inter_subset_iff hα).mpr hαN)]
      with k hk j hj L hL hp
    obtain ⟨h1, h2⟩ := Nat.find_spec (hR k)
    exact (hmiss hα).mp (hk (γ k) (hγ k) j (h1.trans hj)) ⟨h2 j hj, L, hL, hp⟩

end Setting

end TopologyByExample.Forcing.PointKept
