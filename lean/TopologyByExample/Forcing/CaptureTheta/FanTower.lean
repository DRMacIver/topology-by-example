/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.RegularOpen
public import TopologyByExample.Forcing.CaptureTheta.FanComplete

/-!
# Lifting `StrongThetaTower` across an ultrafilter fan step (`L`)

We connect `StrongThetaTower`, `fanProd_complete_embed`, and
`CaptureTheta.RegularOpen` to construct the next extra-vertex tower at an
`L` fan step (`notes/forcing/eight-models/extensions.md` lines 230–250,
281–305):

1. `strongCompleteEmbed`: converts any `StrongThetaTower M X`'s right-padding
   map `T.embed n k` into a genuine `CompleteEmbedding (T.order n) (T.order (n + k))`
   (normalizing `one ↦ one`), order-equivalent to `T.embed n k`.
2. `roEmbedFn_mono`, `roEmbedFn_def`, `roEmbedFn_eq_of_equiv`,
   `roEmbedFn_comp_equiv`: monotonicity, definability, equivalence-invariance,
   and coherent composition of `roEmbedFn` up to order equivalence.
3. `roTowerOfEmbed`: packages any family of ccc posets `FP n` equipped with
   complete embeddings `emb n k : FP n → FP (n + k)` commuting up to order
   equivalence (plus a quotient link) into a full `StrongThetaTower M X`.
4. `fanCompleteEmbed_comp_equiv`: proves that the complete embeddings produced
   by `fanProd_complete_embed` over `strongCompleteEmbed T` commute up to order
   equivalence (via `preimage` equality and `val_mapNiceName`).
5. `roFanTower`: instantiates `roTowerOfEmbed` for an `L` fan step
   `n ↦ roPoset (fanProdPoset (T.order n) (U n))`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide
open CaptureIteration CaptureFan

variable {M : CTM.{u}} {P Q R : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {X p q r s t τ σ A B : ZFSet.{u}}

/-! ### Helper: graph membership -/

private theorem graphOf' {A B f a : ZFSet.{u}} (hf : ZFSet.IsFunc A B f) (ha : a ∈ A) :
    ZFSet.pair a (apply f a) ∈ f :=
  pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ ha)

/-! ### `CompleteEmbedding` from a `StrongThetaTower` -/

/-- Underlying graph of the normalized right-padding embedding
`T.order n → T.order (n + k)` (sending `one ↦ one` and `p ≠ one ↦ T.embed n k p`). -/
def strongEmbedFn (T : StrongThetaTower M X) (n k : ℕ) : ZFSet.{u} :=
  ZFSet.pairSep
    (fun p q ↦ (p = (T.order n).one ∧ q = (T.order (n + k)).one) ∨
      (p ≠ (T.order n).one ∧ q = T.embed n k p))
    (T.order n).P (T.order (n + k)).P

/-- Evaluation of `strongEmbedFn` at `one`. -/
theorem strongEmbedFn_one (T : StrongThetaTower M X) (n k : ℕ)
    (hfunc : ZFSet.IsFunc (T.order n).P (T.order (n + k)).P (strongEmbedFn T n k)) :
    apply (strongEmbedFn T n k) (T.order n).one = (T.order (n + k)).one :=
  apply_eq_of_mem (isFunction_of_isFunc hfunc)
    (Filling.pair_mem_pairSep.mpr
      ⟨(T.order n).one_mem_P, (T.order (n + k)).one_mem_P, .inl ⟨rfl, rfl⟩⟩)

/-- Evaluation of `strongEmbedFn` at `p ≠ one`. -/
theorem strongEmbedFn_ne (T : StrongThetaTower M X) (n k : ℕ)
    (hfunc : ZFSet.IsFunc (T.order n).P (T.order (n + k)).P (strongEmbedFn T n k))
    (hp : p ∈ (T.order n).P) (hne : p ≠ (T.order n).one) :
    apply (strongEmbedFn T n k) p = T.embed n k p :=
  apply_eq_of_mem (isFunction_of_isFunc hfunc)
    (Filling.pair_mem_pairSep.mpr
      ⟨hp, T.embed_mem n k p hp, .inr ⟨hne, rfl⟩⟩)

/-- Every `StrongThetaTower` right-padding `T.embed n k` defines a
`CompleteEmbedding (T.order n) (T.order (n + k))`. -/
def strongCompleteEmbed (T : StrongThetaTower M X) (n k : ℕ) :
    CompleteEmbedding (T.order n) (T.order (n + k)) := by
  have hQ1 : (T.order n).one ∈ M.carrier := (T.order n).one_mem
  have hP1 : (T.order (n + k)).one ∈ M.carrier := (T.order (n + k)).one_mem
  have hd := T.embed_def n k
  have hfn_mem : strongEmbedFn T n k ∈ M.carrier := by
    have hdef : Definable2 M.carrier fun p q ↦
        (p = (T.order n).one ∧ q = (T.order (n + k)).one) ∨
        (p ≠ (T.order n).one ∧ (p ∈ (T.order n).P ∧ q = T.embed n k p)) := by
      zfdef [hd]
    have heq : strongEmbedFn T n k = ZFSet.pairSep (fun p q ↦
        (p = (T.order n).one ∧ q = (T.order (n + k)).one) ∨
        (p ≠ (T.order n).one ∧ (p ∈ (T.order n).P ∧ q = T.embed n k p)))
        (T.order n).P (T.order (n + k)).P := by
      ext z; simp only [strongEmbedFn, ZFSet.mem_pairSep]
      refine exists_congr fun a ↦ and_congr_right fun ha ↦
        exists_congr fun b ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
      exact or_congr_right (and_congr_right fun _ ↦ ⟨fun h ↦ ⟨ha, h⟩, And.right⟩)
    rw [heq]
    exact pairSep_mem hdef (T.order n).P_mem (T.order (n + k)).P_mem
  have hfunc : ZFSet.IsFunc (T.order n).P (T.order (n + k)).P (strongEmbedFn T n k) := by
    refine ⟨Filling.pairSep_subset, fun a ha ↦ ?_⟩
    by_cases h1 : a = (T.order n).one
    · refine ⟨(T.order (n + k)).one,
        Filling.pair_mem_pairSep.mpr ⟨ha, (T.order (n + k)).one_mem_P, .inl ⟨h1, rfl⟩⟩, ?_⟩
      intro b hb
      rcases (Filling.pair_mem_pairSep.mp hb).2.2 with ⟨_, hb'⟩ | ⟨hne, _⟩
      · exact hb'
      · exact (hne h1).elim
    · refine ⟨T.embed n k a,
        Filling.pair_mem_pairSep.mpr ⟨ha, T.embed_mem n k a ha, .inr ⟨h1, rfl⟩⟩, ?_⟩
      intro b hb
      rcases (Filling.pair_mem_pairSep.mp hb).2.2 with ⟨h', _⟩ | ⟨_, hb'⟩
      · exact (h1 h').elim
      · exact hb'
  have hle_eq : ∀ a ∈ (T.order n).P,
      (T.order (n + k)).Le (apply (strongEmbedFn T n k) a) (T.embed n k a) ∧
      (T.order (n + k)).Le (T.embed n k a) (apply (strongEmbedFn T n k) a) := by
    intro a ha
    by_cases h1 : a = (T.order n).one
    · subst h1
      rw [strongEmbedFn_one T n k hfunc]
      have htop : (T.order (n + k)).Le (T.order (n + k)).one
          (T.embed n k (T.order n).one) := by
        refine T.pull_cone n k (T.order (n + k)).one (T.order n).one
          (T.order (n + k)).one_mem_P (T.order n).one_mem_P ?_
        rw [(T.proj n k).map_one]
        exact (T.order n).le_refl _ (T.order n).one_mem_P
      exact ⟨htop, (T.order (n + k)).le_one _ (T.embed_mem n k _ (T.order n).one_mem_P)⟩
    · rw [strongEmbedFn_ne T n k hfunc ha h1]
      exact ⟨(T.order (n + k)).le_refl _ (T.embed_mem n k a ha),
        (T.order (n + k)).le_refl _ (T.embed_mem n k a ha)⟩
  refine {
    fn := strongEmbedFn T n k
    fn_mem := hfn_mem
    isFunc := hfunc
    map_one := strongEmbedFn_one T n k hfunc
    mono := fun q₁ hq₁ q₂ hq₂ hle ↦
      (hle_eq q₁ hq₁).1.trans ((T.embed_mono n k q₁ q₂ hle).trans (hle_eq q₂ hq₂).2)
    incompat := fun q₁ hq₁ q₂ hq₂ hinc ⟨c, hc, hc₁, hc₂⟩ ↦ by
      have hc1' := hc₁.trans (hle_eq q₁ hq₁).1
      have hc2' := hc₂.trans (hle_eq q₂ hq₂).1
      have hf1 := (T.proj n k).mono c hc _ (T.embed_mem n k q₁ hq₁) hc1'
      have hf2 := (T.proj n k).mono c hc _ (T.embed_mem n k q₂ hq₂) hc2'
      rw [T.forget_embed n k q₁ hq₁] at hf1
      rw [T.forget_embed n k q₂ hq₂] at hf2
      exact hinc ⟨apply (T.forget n k) c, apply_mem_codomain (T.proj n k).func hc, hf1, hf2⟩
    reduction := fun b hb ↦ by
      refine ⟨apply (T.forget n k) b, apply_mem_codomain (T.proj n k).func hb,
        fun q' hq' hle ↦ ?_⟩
      obtain ⟨b', hb', hb'b, hfb'⟩ := (T.proj n k).lift b hb q' hq' hle
      have hb'e := T.pull_cone n k b' q' hb' hq' hfb'
      exact ⟨b', hb', hb'e.trans (hle_eq q' hq').2, hb'b⟩
  }

/-- `strongCompleteEmbed` is order-equivalent to `T.embed` at every condition. -/
theorem strongCompleteEmbed_equiv (T : StrongThetaTower M X) (n k : ℕ)
    (hp : p ∈ (T.order n).P) :
    (T.order (n + k)).Le (apply (strongCompleteEmbed T n k).fn p) (T.embed n k p) ∧
    (T.order (n + k)).Le (T.embed n k p) (apply (strongCompleteEmbed T n k).fn p) := by
  by_cases h1 : p = (T.order n).one
  · subst h1
    change (T.order (n + k)).Le (apply (strongEmbedFn T n k) (T.order n).one) _ ∧
      (T.order (n + k)).Le _ (apply (strongEmbedFn T n k) (T.order n).one)
    rw [strongEmbedFn_one T n k (strongCompleteEmbed T n k).isFunc]
    refine ⟨T.pull_cone n k _ _ (T.order (n + k)).one_mem_P (T.order n).one_mem_P ?_,
      (T.order (n + k)).le_one _ (T.embed_mem n k _ (T.order n).one_mem_P)⟩
    rw [(T.proj n k).map_one]
    exact (T.order n).le_refl _ (T.order n).one_mem_P
  · change (T.order (n + k)).Le (apply (strongEmbedFn T n k) p) _ ∧
      (T.order (n + k)).Le _ (apply (strongEmbedFn T n k) p)
    rw [strongEmbedFn_ne T n k (strongCompleteEmbed T n k).isFunc hp h1]
    exact ⟨(T.order (n + k)).le_refl _ (T.embed_mem n k p hp),
      (T.order (n + k)).le_refl _ (T.embed_mem n k p hp)⟩

/-- `strongCompleteEmbed` commutes with addition up to order equivalence. -/
theorem strongCompleteEmbed_add_equiv (T : StrongThetaTower M X) (n k r : ℕ)
    (hp : p ∈ (T.order n).P) :
    (T.order (n + (k + r))).Le
      (apply (strongCompleteEmbed T n (k + r)).fn p)
      (apply (strongCompleteEmbed T (n + k) r).fn
        (apply (strongCompleteEmbed T n k).fn p)) ∧
    (T.order (n + (k + r))).Le
      (apply (strongCompleteEmbed T (n + k) r).fn
        (apply (strongCompleteEmbed T n k).fn p))
      (apply (strongCompleteEmbed T n (k + r)).fn p) := by
  have he1 := strongCompleteEmbed_equiv T n (k + r) hp
  have he2 := strongCompleteEmbed_equiv T n k hp
  have hp1 := (strongCompleteEmbed T n k).apply_mem_P hp
  have he3 := strongCompleteEmbed_equiv T (n + k) r hp1
  have hcast : ∀ {a b : ℕ} (h : a = b) {x y : ZFSet.{u}},
      (T.order a).Le x y → (T.order b).Le x y := by
    intro a b h x y hle; subst h; exact hle
  have hmid1 : (T.order (n + (k + r))).Le (T.embed n (k + r) p)
      (T.embed (n + k) r (apply (strongCompleteEmbed T n k).fn p)) := by
    rw [T.embed_add n k r p hp]
    exact hcast (Nat.add_assoc n k r)
      (T.embed_mono (n + k) r _ _ he2.2)
  have hmid2 : (T.order (n + (k + r))).Le
      (T.embed (n + k) r (apply (strongCompleteEmbed T n k).fn p))
      (T.embed n (k + r) p) := by
    rw [T.embed_add n k r p hp]
    exact hcast (Nat.add_assoc n k r)
      (T.embed_mono (n + k) r _ _ he2.1)
  have he3' : (T.order (n + (k + r))).Le
      (apply (strongCompleteEmbed T (n + k) r).fn (apply (strongCompleteEmbed T n k).fn p))
      (T.embed (n + k) r (apply (strongCompleteEmbed T n k).fn p)) ∧
      (T.order (n + (k + r))).Le
      (T.embed (n + k) r (apply (strongCompleteEmbed T n k).fn p))
      (apply (strongCompleteEmbed T (n + k) r).fn (apply (strongCompleteEmbed T n k).fn p)) :=
    ⟨hcast (Nat.add_assoc n k r) he3.1, hcast (Nat.add_assoc n k r) he3.2⟩
  exact ⟨he1.1.trans (hmid1.trans he3'.2), he3'.1.trans (hmid2.trans he1.2)⟩

/-! ### Monotonicity, definability, and equivalence-invariance of `roEmbedFn` -/

/-- `roEmbedFn i` is monotone with respect to inclusion. -/
theorem roEmbedFn_mono (i : CompleteEmbedding Q P) (hA : A ∈ roCarrier Q) (hB : B ∈ roCarrier Q)
    (hle : (roPoset Q).Le A B) :
    (roPoset P).Le (roEmbedFn i A) (roEmbedFn i B) := by
  refine roPoset_le.mpr ⟨roEmbedFn_mem_ro i hA, roEmbedFn_mem_ro i hB, ?_⟩
  refine roClose_mono fun p hp ↦ ?_
  obtain ⟨hpP, a, haA, hap⟩ := ZFSet.mem_sep.mp hp
  exact ZFSet.mem_sep.mpr ⟨hpP, a, (roPoset_le.mp hle).2.2 haA, hap⟩

/-- `roEmbedFn i` is definable in `M.carrier`. -/
theorem roEmbedFn_def (i : CompleteEmbedding Q P) :
    Definable2 M.carrier fun A B ↦ A ∈ (roPoset Q).P ∧ B = roEmbedFn i A := by
  have him := i.fn_mem
  have hPm := P.P_mem
  have hPlm := P.le_mem
  have hQm := (roPoset Q).P_mem
  have h : Definable2 M.carrier fun A B ↦
      A ∈ (roPoset Q).P ∧ ∀ p ∈ M.carrier, p ∈ B ↔
        p ∈ P.P ∧ ∀ p' ∈ P.P, P.Le p' p →
          ∃ q ∈ P.P, (∃ a ∈ A, ZFSet.pair a q ∈ i.fn) ∧ P.Compat p' q := by
    zfdef [CapturePatterns.le_def P, compat_def P]
  refine h.of_iff fun ρ hρ ↦ ?_
  refine and_congr_right fun _ ↦ ?_
  constructor
  · intro hall
    refine ZFSet.ext fun p ↦ ?_
    by_cases hpM : p ∈ M.carrier
    · refine (hall p hpM).trans ?_
      change _ ↔ p ∈ roClose P (ZFSet.sep (fun q ↦ ∃ a ∈ ρ 0, ZFSet.pair a q ∈ i.fn) P.P)
      rw [mem_roClose]
      refine and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦
        exists_congr fun _ ↦ ?_
      rw [ZFSet.mem_sep, and_assoc]
    · constructor
      · intro hpB; exact (hpM (trans (hρ 1) hpB)).elim
      · intro hpE; exact (hpM (trans P.P_mem (roClose_sub hpE))).elim
  · intro heq p _
    rw [show ρ 1 = roEmbedFn i (ρ 0) from heq]
    change p ∈ roClose P (ZFSet.sep (fun q ↦ ∃ a ∈ ρ 0, ZFSet.pair a q ∈ i.fn) P.P) ↔ _
    rw [mem_roClose]
    refine and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦
      exists_congr fun _ ↦ ?_
    rw [ZFSet.mem_sep, and_assoc]

/-- Two order-equivalent complete embeddings induce the exact same `roEmbedFn`. -/
theorem roEmbedFn_eq_of_equiv {i₁ i₂ : CompleteEmbedding Q P}
    (heq : ∀ q ∈ Q.P, P.Le (apply i₁.fn q) (apply i₂.fn q) ∧
      P.Le (apply i₂.fn q) (apply i₁.fn q))
    (hA : A ∈ roCarrier Q) :
    roEmbedFn i₁ A = roEmbedFn i₂ A := by
  have hAsub := (mem_roCarrier.mp hA).2.1
  have hdir : ∀ {j₁ j₂ : CompleteEmbedding Q P},
      (∀ q ∈ Q.P, P.Le (apply j₁.fn q) (apply j₂.fn q)) →
      roEmbedFn j₁ A ⊆ roEmbedFn j₂ A := by
    intro j₁ j₂ hle p hp
    refine (mem_roCarrier.mp (roEmbedFn_mem_ro j₂ hA)).2.2.2 p (roClose_sub hp)
      fun p' hp' hp'p ↦ ?_
    obtain ⟨q, hqS, r, hr, hrp', hrq⟩ := (mem_roClose.mp hp).2 p' hp' hp'p
    obtain ⟨-, a, haA, hqa⟩ := ZFSet.mem_sep.mp hqS
    have hqeq : q = apply j₁.fn a :=
      (apply_eq_of_mem (isFunction_of_isFunc j₁.isFunc) hqa).symm
    have hmem2 : apply j₂.fn a ∈
        ZFSet.sep (fun x ↦ ∃ a ∈ A, ZFSet.pair a x ∈ j₂.fn) P.P :=
      ZFSet.mem_sep.mpr ⟨j₂.apply_mem_P (hAsub haA), a, haA, graphOf' j₂.isFunc (hAsub haA)⟩
    exact ⟨apply j₂.fn a, mem_roClose_of_mem (j₂.apply_mem_P (hAsub haA)) hmem2,
      r, hr, hrp', (hqeq ▸ hrq).trans (hle a (hAsub haA))⟩
  exact ZFSet.ext fun p ↦ ⟨fun hp ↦ hdir (fun q hq ↦ (heq q hq).1) hp,
    fun hp ↦ hdir (fun q hq ↦ (heq q hq).2) hp⟩

/-- Composition of `roEmbedFn` along complete embeddings that commute up to order
equivalence. -/
theorem roEmbedFn_comp_equiv {i₁ : CompleteEmbedding P Q} {i₂ : CompleteEmbedding Q R}
    {i₁₂ : CompleteEmbedding P R}
    (heq : ∀ p ∈ P.P,
      R.Le (apply i₁₂.fn p) (apply i₂.fn (apply i₁.fn p)) ∧
      R.Le (apply i₂.fn (apply i₁.fn p)) (apply i₁₂.fn p))
    (hA : A ∈ roCarrier P) :
    roEmbedFn i₁₂ A = roEmbedFn i₂ (roEmbedFn i₁ A) := by
  have hAsub := (mem_roCarrier.mp hA).2.1
  have h12 := roEmbedFn_mem_ro i₁₂ hA
  have h21 := roEmbedFn_mem_ro i₂ (roEmbedFn_mem_ro i₁ hA)
  refine ZFSet.ext fun r ↦ ⟨fun hr ↦ ?_, fun hr ↦ ?_⟩
  · refine (mem_roCarrier.mp h21).2.2.2 r (roClose_sub hr) fun r' hr' hr'r ↦ ?_
    obtain ⟨x, hxS, s, hs, hsr', hsx⟩ := (mem_roClose.mp hr).2 r' hr' hr'r
    obtain ⟨-, a, haA, hxa⟩ := ZFSet.mem_sep.mp hxS
    have hxeq : x = apply i₁₂.fn a :=
      (apply_eq_of_mem (isFunction_of_isFunc i₁₂.isFunc) hxa).symm
    have h1a : apply i₁.fn a ∈ roEmbedFn i₁ A :=
      mem_roClose_of_mem (i₁.apply_mem_P (hAsub haA))
        (ZFSet.mem_sep.mpr ⟨i₁.apply_mem_P (hAsub haA), a, haA, graphOf' i₁.isFunc (hAsub haA)⟩)
    have h21a : apply i₂.fn (apply i₁.fn a) ∈ roEmbedFn i₂ (roEmbedFn i₁ A) :=
      mem_roClose_of_mem (i₂.apply_mem_P (i₁.apply_mem_P (hAsub haA)))
        (ZFSet.mem_sep.mpr ⟨i₂.apply_mem_P (i₁.apply_mem_P (hAsub haA)),
          apply i₁.fn a, h1a, graphOf' i₂.isFunc (i₁.apply_mem_P (hAsub haA))⟩)
    exact ⟨apply i₂.fn (apply i₁.fn a), h21a,
      s, hs, hsr', (hxeq ▸ hsx).trans (heq a (hAsub haA)).1⟩
  · refine (mem_roCarrier.mp h12).2.2.2 r (roClose_sub hr) fun r' hr' hr'r ↦ ?_
    obtain ⟨b, hbS, s, hs, hsr', hsb⟩ := (mem_roClose.mp hr).2 r' hr' hr'r
    obtain ⟨-, q, hqE, hbq⟩ := ZFSet.mem_sep.mp hbS
    have hbeq : b = apply i₂.fn q :=
      (apply_eq_of_mem (isFunction_of_isFunc i₂.isFunc) hbq).symm
    obtain ⟨s₀, hs₀, hred⟩ := i₂.reduction s hs
    have hcs₀q : Q.Compat s₀ q := by
      by_contra hinc
      obtain ⟨u, hu, hus₀, hus⟩ := hred s₀ hs₀ (Q.le_refl s₀ hs₀)
      exact i₂.incompat s₀ hs₀ q (roClose_sub hqE) hinc
        ⟨u, hu, hus₀, hus.trans (hbeq ▸ hsb)⟩
    obtain ⟨s', hs', hs's₀, hs'q⟩ := hcs₀q
    obtain ⟨c, hcS, t, ht, hts', htc⟩ := (mem_roClose.mp hqE).2 s' hs' hs'q
    obtain ⟨-, a, haA, hca⟩ := ZFSet.mem_sep.mp hcS
    have hceq : c = apply i₁.fn a :=
      (apply_eq_of_mem (isFunction_of_isFunc i₁.isFunc) hca).symm
    obtain ⟨u, hu, hut, hus⟩ := hred t ht (hts'.trans hs's₀)
    have hle_a : R.Le u (apply i₁₂.fn a) :=
      (hut.trans (i₂.mono t ht (apply i₁.fn a)
        (i₁.apply_mem_P (hAsub haA)) (hceq ▸ htc))).trans (heq a (hAsub haA)).2
    exact ⟨apply i₁₂.fn a,
      mem_roClose_of_mem (i₁₂.apply_mem_P (hAsub haA))
        (ZFSet.mem_sep.mpr ⟨i₁₂.apply_mem_P (hAsub haA), a, haA,
          graphOf' i₁₂.isFunc (hAsub haA)⟩),
      u, hu, hus.trans hsr', hle_a⟩

/-! ### Generic `StrongThetaTower` from commuting complete embeddings -/

/-- Build a `StrongThetaTower M X` on `n ↦ roPoset (FP n)` from any family of
ccc forcing posets `FP n`, complete embeddings `emb n k : FP n → FP (n + k)`
commuting up to order equivalence, and a quotient link. -/
def roTowerOfEmbed (FP : ℕ → ForcingPoset M.carrier)
    (hccc : ∀ n, HasCCC M.carrier (FP n))
    (emb : ∀ n k, CompleteEmbedding (FP n) (FP (n + k)))
    (hcomm : ∀ n k r, ∀ p ∈ (FP n).P,
      let e12 := emb n (k + r)
      let e1 := emb n k
      let e2 := emb (n + k) r
      let p2 : ZFSet.{u} := apply e2.fn (apply e1.fn p)
      (FP (n + (k + r))).Le (apply e12.fn p) p2 ∧
      (FP (n + (k + r))).Le p2 (apply e12.fn p))
    (hquot : ∀ (n : ℕ) (G : Set ZFSet.{u})
      (hG : IsGeneric (roPoset (FP n)) G) (k : ℕ),
      ∃ e ∈ (M.extend (roPoset (FP n)) hG).carrier,
        ZFSet.IsFunc (positives (M.extend (roPoset (FP n)) hG).carrier X (zfNat k))
          (quotientCarrier (roPoset (FP n)) (roPoset (FP (n + k)))
            (roProjGraph (emb n k)) G) e ∧
        ∀ A ∈ positives (M.extend (roPoset (FP n)) hG).carrier X (zfNat k),
          ∀ B ∈ positives (M.extend (roPoset (FP n)) hG).carrier X (zfNat k),
            (quotientPoset (roPoset (FP n)) (roPoset (FP (n + k)))
              (roProjGraph (emb n k)) (hasProjection_roProj (emb n k)) hG).Compat
              (apply e A) (apply e B) →
            Positive (M.extend (roPoset (FP n)) hG).carrier X (zfNat k) (A ∩ B)) :
    StrongThetaTower M X where
  order n := roPoset (FP n)
  forget n k := roProjGraph (emb n k)
  ccc n := ro_ccc (hccc n)
  proj n k := hasProjection_roProj (emb n k)
  quotient := hquot
  embed n k := roEmbedFn (emb n k)
  embed_mem n k _ hA := roEmbedFn_mem_ro (emb n k) hA
  embed_mono n k _ _ hle :=
    roEmbedFn_mono (emb n k) (roPoset_le.mp hle).1 (roPoset_le.mp hle).2.1 hle
  embed_def n k := roEmbedFn_def (emb n k)
  embed_add n k r A hA := by
    have hcast : ∀ {a b : ℕ} (h : a = b)
        (e2 : CompleteEmbedding (FP (n + k)) (FP a))
        (e2' : CompleteEmbedding (FP (n + k)) (FP b)),
        (∀ q ∈ (FP (n + k)).P, apply e2.fn q = apply e2'.fn q) →
        roEmbedFn e2 (roEmbedFn (emb n k) A) = roEmbedFn e2' (roEmbedFn (emb n k) A) := by
      intro a b h e2 e2' heq
      subst h
      exact roEmbedFn_eq_of_equiv
        (fun q hq ↦ by
          rw [heq q hq]
          exact ⟨(FP a).le_refl _ (e2'.apply_mem_P hq), (FP a).le_refl _ (e2'.apply_mem_P hq)⟩)
        (roEmbedFn_mem_ro (emb n k) hA)
    let e2_cast : CompleteEmbedding (FP (n + k)) (FP (n + (k + r))) :=
      Nat.add_assoc n k r ▸ emb (n + k) r
    have hce : ∀ q ∈ (FP (n + k)).P,
        apply e2_cast.fn q = apply (emb (n + k) r).fn q := by
      intro q _
      have hfn_cast : ∀ {a b : ℕ} (h : a = b) (e : CompleteEmbedding (FP (n + k)) (FP a)),
          (h ▸ e : CompleteEmbedding (FP (n + k)) (FP b)).fn = e.fn := by
        intro a b h e; subst h; rfl
      exact congrArg (fun f ↦ apply f q) (hfn_cast (Nat.add_assoc n k r) (emb (n + k) r))
    have heq_comm : ∀ p ∈ (FP n).P,
        (FP (n + (k + r))).Le (apply (emb n (k + r)).fn p)
          (apply e2_cast.fn (apply (emb n k).fn p)) ∧
        (FP (n + (k + r))).Le (apply e2_cast.fn (apply (emb n k).fn p))
          (apply (emb n (k + r)).fn p) := by
      intro p hp
      rw [hce _ ((emb n k).apply_mem_P hp)]
      exact hcomm n k r p hp
    calc roEmbedFn (emb n (k + r)) A
        = roEmbedFn e2_cast (roEmbedFn (emb n k) A) :=
          roEmbedFn_comp_equiv heq_comm hA
      _ = roEmbedFn (emb (n + k) r) (roEmbedFn (emb n k) A) :=
          hcast (Nat.add_assoc n k r).symm e2_cast (emb (n + k) r) hce
  forget_embed n k A hA := by
    have hp := hasProjection_roProj (emb n k)
    have hmem := roEmbedFn_mem_ro (emb n k) hA
    have happ : apply (roProjGraph (emb n k)) (roEmbedFn (emb n k) A) =
        roProjFn (emb n k) (roEmbedFn (emb n k) A) :=
      apply_eq_of_mem (isFunction_of_isFunc hp.func)
        (Filling.pair_mem_pairSep.mpr ⟨hmem, roProjFn_mem_ro (emb n k) hmem, rfl⟩)
    rw [happ, roProjFn_roEmbedFn (emb n k) hA]
  pull_cone n k B A hB hA hle := by
    have hp := hasProjection_roProj (emb n k)
    have happ : apply (roProjGraph (emb n k)) B = roProjFn (emb n k) B :=
      apply_eq_of_mem (isFunction_of_isFunc hp.func)
        (Filling.pair_mem_pairSep.mpr ⟨hB, roProjFn_mem_ro (emb n k) hB, rfl⟩)
    rw [happ] at hle
    exact roPoset_le.mpr ⟨hB, roEmbedFn_mem_ro (emb n k) hA,
      (ro_pull_cone_iff (emb n k) hB hA).mp (roPoset_le.mp hle).2.2⟩

/-! ### Instantiation for an `L` fan step -/

/-- Evaluation of `fanEmbedFn` on any condition `(p, s, τ)`. -/
theorem fanEmbedFn_apply {P₁ P₂ : ForcingPoset M.carrier} {U₁ U₂ : ZFSet.{u}}
    {hU₁ : Name P₁ U₁} {hU₂ : Name P₂ U₂}
    {hf₁ : ∀ G, ∀ hG : IsGeneric P₁ G, IsFamily (M.extend P₁ hG).carrier (val G U₁)}
    {hf₂ : ∀ G, ∀ hG : IsGeneric P₂ G, IsFamily (M.extend P₂ hG).carrier (val G U₂)}
    (i : CompleteEmbedding P₁ P₂)
    (e : CompleteEmbedding (fanProdPoset P₁ U₁ hU₁ hf₁) (fanProdPoset P₂ U₂ hU₂ hf₂))
    (he : e.fn = fanEmbedFn i U₁ U₂)
    {p s τ : ZFSet.{u}} (hc : ZFSet.pair p (ZFSet.pair s τ) ∈ (fanProdPoset P₁ U₁ hU₁ hf₁).P) :
    apply e.fn (ZFSet.pair p (ZFSet.pair s τ)) =
      ZFSet.pair (apply i.fn p) (ZFSet.pair s (mapNiceName i τ)) := by
  obtain ⟨p', hp', s', hs', τ', hτ', heq, _⟩ := mem_fanCarrier.mp hc
  obtain ⟨rfl, hr⟩ := ZFSet.pair_inj.mp heq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr
  have hmem : ZFSet.pair (ZFSet.pair p (ZFSet.pair s τ))
      (ZFSet.pair (apply i.fn p) (ZFSet.pair s (mapNiceName i τ))) ∈ e.fn := by
    have hcod := e.apply_mem_P hc
    rw [he] at hcod ⊢
    exact Filling.pair_mem_pairSep.mpr
      ⟨hc, by
        have hgp := graphOf' e.isFunc hc
        rw [he] at hgp
        obtain ⟨-, hd, p'', _, s'', _, τ'', _, hce, hde⟩ := Filling.pair_mem_pairSep.mp hgp
        obtain ⟨rfl, hr'⟩ := ZFSet.pair_inj.mp hce
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr'
        rwa [← hde],
       p, hp', s, hs', τ, hτ', rfl, rfl⟩
  exact apply_eq_of_mem (isFunction_of_isFunc e.isFunc) hmem

/-- Composition of `fanEmbedFn` over order-equivalent `CompleteEmbedding`s
is order-equivalent on every condition of `fanProdPoset P₁ U₁`. -/
theorem fanEmbedFn_comp_equiv {P₁ P₂ P₃ : ForcingPoset M.carrier}
    {U₁ U₂ U₃ : ZFSet.{u}}
    {hU₁ : Name P₁ U₁} {hU₂ : Name P₂ U₂} {hU₃ : Name P₃ U₃}
    {hf₁ : ∀ G, ∀ hG : IsGeneric P₁ G, IsFamily (M.extend P₁ hG).carrier (val G U₁)}
    {hf₂ : ∀ G, ∀ hG : IsGeneric P₂ G, IsFamily (M.extend P₂ hG).carrier (val G U₂)}
    {hf₃ : ∀ G, ∀ hG : IsGeneric P₃ G, IsFamily (M.extend P₃ hG).carrier (val G U₃)}
    (i₁ : CompleteEmbedding P₁ P₂) (i₂ : CompleteEmbedding P₂ P₃)
    (i₁₂ : CompleteEmbedding P₁ P₃)
    (heq : ∀ p ∈ P₁.P,
      P₃.Le (apply i₁₂.fn p) (apply i₂.fn (apply i₁.fn p)) ∧
      P₃.Le (apply i₂.fn (apply i₁.fn p)) (apply i₁₂.fn p))
    (e₁ : CompleteEmbedding (fanProdPoset P₁ U₁ hU₁ hf₁) (fanProdPoset P₂ U₂ hU₂ hf₂))
    (e₂ : CompleteEmbedding (fanProdPoset P₂ U₂ hU₂ hf₂) (fanProdPoset P₃ U₃ hU₃ hf₃))
    (e₁₂ : CompleteEmbedding (fanProdPoset P₁ U₁ hU₁ hf₁) (fanProdPoset P₃ U₃ hU₃ hf₃))
    (he₁ : e₁.fn = fanEmbedFn i₁ U₁ U₂)
    (he₂ : e₂.fn = fanEmbedFn i₂ U₂ U₃)
    (he₁₂ : e₁₂.fn = fanEmbedFn i₁₂ U₁ U₃)
    {c : ZFSet.{u}} (hc : c ∈ (fanProdPoset P₁ U₁ hU₁ hf₁).P) :
    (fanProdPoset P₃ U₃ hU₃ hf₃).Le (apply e₁₂.fn c) (apply e₂.fn (apply e₁.fn c)) ∧
    (fanProdPoset P₃ U₃ hU₃ hf₃).Le (apply e₂.fn (apply e₁.fn c)) (apply e₁₂.fn c) := by
  have hpre : ∀ {G : Set ZFSet.{u}} (hG : IsGeneric P₃ G),
      i₁₂.preimage G = i₁.preimage (i₂.preimage G) := by
    intro G hG
    ext p
    simp only [CompleteEmbedding.preimage, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨hp, hpG⟩
      exact ⟨hp, i₁.apply_mem_P hp,
        hG.upward hpG (i₂.apply_mem_P (i₁.apply_mem_P hp)) (heq p hp).1⟩
    · rintro ⟨hp, -, hpG⟩
      exact ⟨hp, hG.upward hpG (i₁₂.apply_mem_P hp) (heq p hp).2⟩
  obtain ⟨p, hp, s, hs, τ, hτ, rfl, _⟩ := mem_fanCarrier.mp hc
  have happ₁ := fanEmbedFn_apply i₁ e₁ he₁ hc
  have hc₁ : ZFSet.pair (apply i₁.fn p) (ZFSet.pair s (mapNiceName i₁ τ)) ∈
      (fanProdPoset P₂ U₂ hU₂ hf₂).P := happ₁ ▸ e₁.apply_mem_P hc
  have happ₂ := fanEmbedFn_apply i₂ e₂ he₂ hc₁
  have happ₁₂ := fanEmbedFn_apply i₁₂ e₁₂ he₁₂ hc
  have hc₁₂ : ZFSet.pair (apply i₁₂.fn p) (ZFSet.pair s (mapNiceName i₁₂ τ)) ∈
      (fanProdPoset P₃ U₃ hU₃ hf₃).P := happ₁₂ ▸ e₁₂.apply_mem_P hc
  have hc₂₁ : ZFSet.pair (apply i₂.fn (apply i₁.fn p))
      (ZFSet.pair s (mapNiceName i₂ (mapNiceName i₁ τ))) ∈
      (fanProdPoset P₃ U₃ hU₃ hf₃).P := happ₂ ▸ e₂.apply_mem_P hc₁
  have hm₁ := mapNiceName_mem i₁ (name_of_mem_nicePool hτ).mem
  have hm₂ := mapNiceName_mem i₂ (name_of_mem_nicePool hm₁).mem
  have hm₁₂ := mapNiceName_mem i₁₂ (name_of_mem_nicePool hτ).mem
  have hval_eq : ∀ {G : Set ZFSet.{u}} (hG : IsGeneric P₃ G),
      val G (mapNiceName i₁₂ τ) = val G (mapNiceName i₂ (mapNiceName i₁ τ)) := by
    intro G hG
    rw [val_mapNiceName i₁₂ hG hτ, val_mapNiceName i₂ hG hm₁,
      val_mapNiceName i₁ (i₂.preimage_isGeneric hG) hτ, hpre hG]
  rw [happ₁₂, happ₁, happ₂]
  constructor
  · exact fanProd_le_iff.mpr ⟨hc₁₂, hc₂₁,
      _, i₁₂.apply_mem_P hp, s, hs, _, hm₁₂,
      _, i₂.apply_mem_P (i₁.apply_mem_P hp), s, hs, _, hm₂,
      rfl, rfl, (heq p hp).1, fun _ h ↦ h,
      (forced_fanSub_iff (hq := i₁₂.apply_mem_P hp) (hσ := hm₁₂) (hτ := hm₂)).mpr
        fun G hG _ ↦ by rw [hval_eq hG]⟩
  · exact fanProd_le_iff.mpr ⟨hc₂₁, hc₁₂,
      _, i₂.apply_mem_P (i₁.apply_mem_P hp), s, hs, _, hm₂,
      _, i₁₂.apply_mem_P hp, s, hs, _, hm₁₂,
      rfl, rfl, (heq p hp).2, fun _ h ↦ h,
      (forced_fanSub_iff (hq := i₂.apply_mem_P (i₁.apply_mem_P hp)) (hσ := hm₂) (hτ := hm₁₂)).mpr
        fun G hG _ ↦ by rw [← hval_eq hG]⟩

set_option linter.longDeclaration false in
/-- Lift a `StrongThetaTower M X` across an `L` fan step via
`roTowerOfEmbed` and `fanProd_complete_embed_spec`. -/
def roFanTower (T : StrongThetaTower M X)
    (U : ℕ → ZFSet.{u})
    (hUn : ∀ n, Name (T.order n) (U n))
    (hfam : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G,
      IsFamily (M.extend (T.order n) hG).carrier (val G (U n)))
    (hext : ∀ n k, ∀ G, ∀ hG : IsGeneric (T.order (n + k)) G,
      ∀ t ∈ finSeqs ZFSet.omega.{u},
      ∀ A ∈ powersetIn
        (M.extend (T.order n) ((strongCompleteEmbed T n k).preimage_isGeneric hG)).carrier
        ZFSet.omega.{u},
        A ∈ fanAt (val ((strongCompleteEmbed T n k).preimage G) (U n)) t ↔
        A ∈ fanAt (val G (U (n + k))) t)
    (hquot : ∀ (n : ℕ) (G : Set ZFSet.{u})
      (hG : IsGeneric (roPoset (fanProdPoset (T.order n) (U n) (hUn n) (hfam n))) G) (k : ℕ),
      let FP := fun m ↦ fanProdPoset (T.order m) (U m) (hUn m) (hfam m)
      let i_nk := Classical.choose
        (fanProd_complete_embed_spec (strongCompleteEmbed T n k)
          (hUP := hUn n) (hUQ := hUn (n + k)) (hfP := hfam n) (hfQ := hfam (n + k))
          (hext n k))
      ∃ e ∈ (M.extend (roPoset (FP n)) hG).carrier,
        ZFSet.IsFunc (positives (M.extend (roPoset (FP n)) hG).carrier X (zfNat k))
          (quotientCarrier (roPoset (FP n)) (roPoset (FP (n + k))) (roProjGraph i_nk) G) e ∧
        ∀ A ∈ positives (M.extend (roPoset (FP n)) hG).carrier X (zfNat k),
          ∀ B ∈ positives (M.extend (roPoset (FP n)) hG).carrier X (zfNat k),
            (quotientPoset (roPoset (FP n)) (roPoset (FP (n + k))) (roProjGraph i_nk)
              (hasProjection_roProj i_nk) hG).Compat (apply e A) (apply e B) →
            Positive (M.extend (roPoset (FP n)) hG).carrier X (zfNat k) (A ∩ B)) :
    StrongThetaTower M X :=
  let FP := fun m ↦ fanProdPoset (T.order m) (U m) (hUn m) (hfam m)
  let emb : ∀ n k, CompleteEmbedding (FP n) (FP (n + k)) := fun n k ↦
    Classical.choose
      (fanProd_complete_embed_spec (strongCompleteEmbed T n k)
        (hUP := hUn n) (hUQ := hUn (n + k)) (hfP := hfam n) (hfQ := hfam (n + k))
        (hext n k))
  let hemb : ∀ n k, (emb n k).fn =
      fanEmbedFn (strongCompleteEmbed T n k) (U n) (U (n + k)) := fun n k ↦
    Classical.choose_spec
      (fanProd_complete_embed_spec (strongCompleteEmbed T n k)
        (hUP := hUn n) (hUQ := hUn (n + k)) (hfP := hfam n) (hfQ := hfam (n + k))
        (hext n k))
  roTowerOfEmbed FP
    (fun n ↦ fanProd_ccc (hUn := hUn n) (hfam := hfam n) (T.ccc n))
    emb
    (fun n k r c hc ↦ by
      let i₁ := strongCompleteEmbed T n k
      let i₂_raw := strongCompleteEmbed T (n + k) r
      let i₂ : CompleteEmbedding (T.order (n + k)) (T.order (n + (k + r))) :=
        Nat.add_assoc n k r ▸ i₂_raw
      let i₁₂ := strongCompleteEmbed T n (k + r)
      let e₂_raw := emb (n + k) r
      let e₂ : CompleteEmbedding (FP (n + k)) (FP (n + (k + r))) :=
        Nat.add_assoc n k r ▸ e₂_raw
      have hfn_cast_T : ∀ {a b : ℕ} (h : a = b)
          (e : CompleteEmbedding (T.order (n + k)) (T.order a)),
          (h ▸ e : CompleteEmbedding (T.order (n + k)) (T.order b)).fn = e.fn := by
        intro a b h e; subst h; rfl
      have hfn_cast_FP : ∀ {a b : ℕ} (h : a = b)
          (e : CompleteEmbedding (FP (n + k)) (FP a)),
          (h ▸ e : CompleteEmbedding (FP (n + k)) (FP b)).fn = e.fn := by
        intro a b h e; subst h; rfl
      have hci₂ : ∀ q ∈ (T.order (n + k)).P,
          apply i₂.fn q = apply i₂_raw.fn q := fun q _ ↦
        congrArg (fun f ↦ apply f q) (hfn_cast_T (Nat.add_assoc n k r) i₂_raw)
      have he₂_fn : e₂.fn = fanEmbedFn i₂ (U (n + k)) (U (n + (k + r))) := by
        have hcast : ∀ {a b : ℕ} (h : a = b)
            (ja : CompleteEmbedding (T.order (n + k)) (T.order a))
            (ea : CompleteEmbedding (FP (n + k)) (FP a)),
            ea.fn = fanEmbedFn ja (U (n + k)) (U a) →
            (h ▸ ea : CompleteEmbedding (FP (n + k)) (FP b)).fn =
              fanEmbedFn (h ▸ ja : CompleteEmbedding (T.order (n + k)) (T.order b))
                (U (n + k)) (U b) := by
          intro a b h ja ea hea; subst h; exact hea
        exact hcast (Nat.add_assoc n k r) i₂_raw e₂_raw (hemb (n + k) r)
      have heq_base : ∀ p ∈ (T.order n).P,
          (T.order (n + (k + r))).Le (apply i₁₂.fn p) (apply i₂.fn (apply i₁.fn p)) ∧
          (T.order (n + (k + r))).Le (apply i₂.fn (apply i₁.fn p)) (apply i₁₂.fn p) := by
        intro p hp
        rw [hci₂ _ (i₁.apply_mem_P hp)]
        exact strongCompleteEmbed_add_equiv T n k r hp
      have hres := fanEmbedFn_comp_equiv i₁ i₂ i₁₂ heq_base (emb n k) e₂ (emb n (k + r))
        (hemb n k) he₂_fn (hemb n (k + r)) hc
      have hce₂ : apply e₂.fn (apply (emb n k).fn c) =
          apply (emb (n + k) r).fn (apply (emb n k).fn c) :=
        congrArg (fun f ↦ apply f (apply (emb n k).fn c))
          (hfn_cast_FP (Nat.add_assoc n k r) e₂_raw)
      rwa [hce₂] at hres)
    hquot

end TopologyByExample.Forcing.CaptureTheta
