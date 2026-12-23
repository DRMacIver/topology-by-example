/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Transfer
public import TopologyByExample.Forcing.HereditaryRows.FreeCopy
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Wip.HereditaryRows3.Avoid
import TopologyByExample.Wip.HereditaryRows3.HechlerTwins

/-!
# Generic free sets for two models which agree below a countable ordinal

Let `N` and `N'` be countable transitive models with the same `ω₁`, and let `S` and `S'` be thin
relations in these models. Suppose that the same finite subsets of the countable ordinal `δ` are
free for both relations, and that the same ones are bounded. Then two conditions whose finite sets
agree below `δ` belong to generic free sets, one for each model, which agree below `δ`.

* `FreePoset.IsFreeReal`: generic free sets over a model.
* `FreePoset.exists_common_free`: the statement above.
* `FreePoset.freeSet`, `FreePoset.IsFreeReal.isGenericSet`: the generic filter on a copy of the
  poset.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreePoset

open TransitiveModel

/-- The set `X` contains `s`, and its other elements are in no member of `F`. -/
@[expose] def Sits (X s F : ZFSet.{u}) : Prop :=
  s ⊆ X ∧ ∀ α ∈ X, α ∉ s → ∀ z ∈ F, α ∉ z

/-- The set `D` of conditions is dense. -/
@[expose] def IsDenseIn (N : Set ZFSet.{u}) [TransitiveModel N] (S D : ZFSet.{u}) : Prop :=
  ∀ s ∈ freeParts N S, ∀ F ∈ promises N S, ∃ t ∈ freeParts N S, ∃ H ∈ promises N S,
    ZFSet.pair t H ∈ D ∧ FLe t H s F

/-- The set `X` is a generic free set over the model `N`. -/
structure IsFreeReal (N : Set ZFSet.{u}) [TransitiveModel N] (S X : ZFSet.{u}) : Prop where
  finite : ∀ c : Set ZFSet.{u}, c.Finite → (∀ x ∈ c, x ∈ X) →
    ∃ s ∈ freeParts N S, s ⊆ X ∧ ∀ x ∈ c, x ∈ s
  meets : ∀ D ∈ N, IsDenseIn N S D → ∃ s ∈ freeParts N S, ∃ F ∈ promises N S,
    ZFSet.pair s F ∈ D ∧ Sits X s F

section Step

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N'] {S S' δ : ZFSet.{u}}

/-- The two models agree about free and bounded finite subsets of `δ`. -/
structure Agree (N N' : Set ZFSet.{u}) [TransitiveModel N] [TransitiveModel N']
    (S S' δ : ZFSet.{u}) : Prop where
  index : aleph1In N' = aleph1In N
  mem : δ ∈ aleph1In N
  free : ∀ c, c ⊆ δ → {x | x ∈ c}.Finite → (c ∈ freeParts N S ↔ c ∈ freeParts N' S')
  bounded : ∀ c, c ⊆ δ → {x | x ∈ c}.Finite → (c ∈ boundedSets N S ↔ c ∈ boundedSets N' S')

theorem Agree.symm (h : Agree N N' S S' δ) : Agree N' N S' S δ :=
  ⟨h.index.symm, h.index ▸ h.mem, fun c h1 h2 ↦ (h.free c h1 h2).symm,
    fun c h1 h2 ↦ (h.bounded c h1 h2).symm⟩

/-- Subsets of bounded sets are bounded. -/
private theorem bounded_subset {A c : ZFSet.{u}} (hA : A ∈ boundedSets N S) (hc : c ∈ N)
    (h : c ⊆ A) : c ∈ boundedSets N S := by
  obtain ⟨-, h1, h2⟩ := mem_boundedSets.mp hA
  exact mem_boundedSets.mpr ⟨hc, h.trans h1, fun d hd hdc ↦ h2 d hd (hdc.trans h)⟩

/-- Subsets of free sets are free. -/
private theorem free_subset {s c : ZFSet.{u}} (hs : s ∈ freeParts N S) (hc : c ∈ N)
    (h : c ⊆ s) : c ∈ freeParts N S := by
  obtain ⟨-, h1, h2, h3⟩ := mem_freeParts.mp hs
  exact mem_freeParts.mpr ⟨hc, h.trans h1, h2.subset fun _ hx ↦ h hx,
    fun α hα β hβ ↦ h3 α (h hα) β (h hβ)⟩

/-- A dense set of one model is met by extensions which agree below `δ`. -/
private theorem Agree.exists_step (h : Agree N N' S S' δ) (hS : Thin N S) (hS' : Thin N' S')
    {D a F a' F' : ZFSet.{u}} (hD : D ∈ N) (hd : IsDenseIn N S D) (ha : a ∈ freeParts N S)
    (hF : F ∈ promises N S) (ha' : a' ∈ freeParts N' S') (hF' : F' ∈ promises N' S')
    (haa : ∀ x ∈ δ, x ∈ a ↔ x ∈ a') : ∃ b ∈ freeParts N S, ∃ H ∈ promises N S,
      ZFSet.pair b H ∈ D ∧ FLe b H a F ∧ ∃ b' ∈ freeParts N' S', FLe b' F' a' F' ∧
        ∀ x ∈ δ, x ∈ b ↔ x ∈ b' := by
  have h1' := aleph1In_mem (M := N')
  have hδ' : δ ∈ aleph1In N' := h.index ▸ h.mem
  have hδs := isOrdinal_aleph1In.isTransitive _ hδ'
  obtain ⟨-, hFB, hFf⟩ := (mem_promises (boundedSets_mem hS'.mem)).mp hF'
  obtain ⟨haN, haW, haf, hafr⟩ := mem_freeParts.mp ha'
  let pre (β : ZFSet.{u}) := ZFSet.sep (fun α ↦ ZFSet.pair α β ∈ S') (aleph1In N')
  obtain ⟨b, hb, H, hH, hbD, hle, hav⟩ := hS.exists_avoiding hD hd h.mem ha hF
    (𝒵 := {x | x ∈ F'} ∪ pre '' {x | x ∈ a'}) (hFf.union (haf.image pre))
    fun z hz c hc hcδ hcf hcz ↦ by
      have hz' : z ∈ boundedSets N' S' := by
        rcases hz with hz | ⟨β, hβ, rfl⟩
        exacts [hFB hz, hS'.preds_mem (haW hβ)]
      obtain ⟨c', hc', -, hcc⟩ := CohenSymmetry.realise_finite (M := N') hcf fun x hx ↦
        TransitiveModel.trans (TransitiveModel.trans h1' hδ') (hcδ hx)
      obtain rfl : c' = c := ZFSet.ext hcc
      exact (mem_boundedSets.mp ((h.bounded c' hcδ hcf).mpr (bounded_subset hz' hc' hcz))).2.2 c' hc
        (fun _ h ↦ h) hcf
  obtain ⟨-, -, hbf, -⟩ := mem_freeParts.mp hb
  have hfin : ({x | x ∈ a'} ∪ {x | x ∈ b ∧ x ∈ δ}).Finite :=
    haf.union (hbf.subset fun _ hx ↦ hx.1)
  obtain ⟨b', hb', -, hbm⟩ := CohenSymmetry.realise_finite (M := N') hfin (by
    rintro x (hx | hx)
    exacts [TransitiveModel.trans haN hx,
      TransitiveModel.trans (TransitiveModel.trans h1' hδ') hx.2])
  have hbb (x : ZFSet.{u}) (hx : x ∈ δ) : x ∈ b ↔ x ∈ b' := by
    rw [hbm]
    refine ⟨fun h ↦ .inr ⟨h, hx⟩, ?_⟩
    rintro (h | h)
    exacts [hle.1 ((haa x hx).mpr h), h.1]
  have hnew {x : ZFSet.{u}} (hx : x ∈ b') (hxa : x ∉ a') : x ∈ b ∧ x ∈ δ ∧ x ∉ a := by
    rcases (hbm x).mp hx with h | h
    · exact (hxa h).elim
    · exact ⟨h.1, h.2, fun h' ↦ hxa ((haa x h.2).mp h')⟩
  -- the part below `δ` is free in the second model
  have hlow : ∀ α ∈ b, ∀ β ∈ b, β ∈ δ → α ∈ β → ZFSet.pair α β ∉ S' := by
    intro α hα β hβ hβδ hαβ
    have hαδ := (isOrdinal_aleph1In.mem hδ').isTransitive _ hβδ hαβ
    have hpf : ({α, β} : Set ZFSet.{u}).Finite := by simp
    have hbN := TransitiveModel.trans (freeParts_mem hS.mem) hb
    obtain ⟨c, hc, -, hcm⟩ := CohenSymmetry.realise_finite (M := N) hpf (by
      rintro x (rfl | rfl)
      exacts [TransitiveModel.trans hbN hα, TransitiveModel.trans hbN hβ])
    have h2 := (h.free c (fun x hx ↦ by
      rcases (hcm x).mp hx with rfl | rfl
      exacts [hαδ, hβδ]) (hpf.subset fun x hx ↦ (hcm x).mp hx)).mp (free_subset hb hc fun x hx ↦ by
        rcases (hcm x).mp hx with rfl | rfl
        exacts [hα, hβ])
    exact (mem_freeParts.mp h2).2.2.2 α ((hcm α).mpr (.inl rfl)) β ((hcm β).mpr (.inr rfl)) hαβ
  refine ⟨b, hb, H, hH, hbD, hle, b', mem_freeParts.mpr ⟨hb', fun x hx ↦ ?_, hfin.subset fun x hx ↦
    (hbm x).mp hx, fun α hα β hβ hαβ ↦ ?_⟩, ⟨fun x hx ↦ (hbm x).mpr (.inl hx), fun _ h ↦ h,
      fun x hx hxa z hz ↦ ?_⟩, hbb⟩
  · rcases (hbm x).mp hx with h | h
    exacts [haW h, hδs h.2]
  · by_cases hβa : β ∈ a'
    · by_cases hαa : α ∈ a'
      · exact hafr α hαa β hβa hαβ
      · obtain ⟨h2, h3, h4⟩ := hnew hα hαa
        exact fun h5 ↦ hav α h2 h4 h3 (pre β) (.inr ⟨β, hβa, rfl⟩) (ZFSet.mem_sep.mpr ⟨hδs h3, h5⟩)
    · obtain ⟨h2, h3, h4⟩ := hnew hβ hβa
      have hαδ := (isOrdinal_aleph1In.mem hδ').isTransitive _ h3 hαβ
      exact hlow α ((hbb α hαδ).mpr hα) β h2 h3 hαβ
  · obtain ⟨h2, h3, h4⟩ := hnew hx hxa
    exact hav x h2 h4 h3 z (.inl hz)

/-- A state of the construction: two conditions which agree below `δ`. -/
private structure State (N N' : Set ZFSet.{u}) [TransitiveModel N] [TransitiveModel N']
    (S S' δ : ZFSet.{u}) where
  s : ZFSet.{u}
  F : ZFSet.{u}
  s' : ZFSet.{u}
  F' : ZFSet.{u}
  s_mem : s ∈ freeParts N S
  F_mem : F ∈ promises N S
  s'_mem : s' ∈ freeParts N' S'
  F'_mem : F' ∈ promises N' S'
  eq : ∀ x ∈ δ, x ∈ s ↔ x ∈ s'

/-- The union of a decreasing sequence of conditions is a generic free set if the sequence meets all
dense sets. -/
private theorem isFreeReal_of_seq {s F : ℕ → ZFSet.{u}} (hs : ∀ n, s n ∈ freeParts N S)
    (hF : ∀ n, F n ∈ promises N S) (hle : ∀ m n, m ≤ n → FLe (s n) (F n) (s m) (F m))
    (hD : ∀ D ∈ N, IsDenseIn N S D → ∃ n, ZFSet.pair (s n) (F n) ∈ D) {X : ZFSet.{u}}
    (hX : ∀ x, x ∈ X ↔ ∃ n, x ∈ s n) : IsFreeReal N S X ∧ ∀ n, Sits X (s n) (F n) := by
  have h (n : ℕ) : Sits X (s n) (F n) := by
    refine ⟨fun x hx ↦ (hX x).mpr ⟨n, hx⟩, fun α hα hαn z hz ↦ ?_⟩
    obtain ⟨m, hm⟩ := (hX α).mp hα
    exact (hle _ _ (le_max_left n m)).2.2 α ((hle _ _ (le_max_right n m)).1 hm) hαn z hz
  refine ⟨⟨fun c hc hcX ↦ ?_, fun D hDN hd ↦ ?_⟩, h⟩
  · have : ∃ n, ∀ x ∈ c, x ∈ s n := by
      induction c, hc using Set.Finite.induction_on with
      | empty => exact ⟨0, fun _ h ↦ h.elim⟩
      | @insert x c _ _ ih =>
        obtain ⟨m, hm⟩ := ih fun y hy ↦ hcX y (.inr hy)
        obtain ⟨n, hn⟩ := (hX x).mp (hcX x (.inl rfl))
        refine ⟨max m n, ?_⟩
        rintro y (rfl | hy)
        exacts [(hle _ _ (le_max_right m n)).1 hn, (hle _ _ (le_max_left m n)).1 (hm y hy)]
    obtain ⟨n, hn⟩ := this
    exact ⟨_, hs n, (h n).1, hn⟩
  · obtain ⟨n, hn⟩ := hD D hDN hd
    exact ⟨_, hs n, _, hF n, hn, h n⟩

/-- **Generic free sets which agree below a countable ordinal.** Two conditions whose finite sets
agree below `δ` belong to generic free sets over the two models which agree below `δ`. -/
theorem exists_common_free (h : Agree N N' S S' δ) (hS : Thin N S) (hS' : Thin N' S')
    (hN : N.Countable) (hN' : N'.Countable) {a F a' F' : ZFSet.{u}} (ha : a ∈ freeParts N S)
    (hF : F ∈ promises N S) (ha' : a' ∈ freeParts N' S') (hF' : F' ∈ promises N' S')
    (haa : ∀ x ∈ δ, x ∈ a ↔ x ∈ a') : ∃ X X', IsFreeReal N S X ∧ IsFreeReal N' S' X' ∧
      Sits X a F ∧ Sits X' a' F' ∧ ∀ x ∈ δ, x ∈ X ↔ x ∈ X' := by
  have := hN.to_subtype
  have := hN'.to_subtype
  have : Nonempty (N ⊕ N') := ⟨.inl ⟨∅, empty_mem N⟩⟩
  let Le (p q : State N N' S S' δ) : Prop := FLe p.s p.F q.s q.F ∧ FLe p.s' p.F' q.s' q.F'
  let P (D : N ⊕ N') (p : State N N' S S' δ) : Prop := D.elim
    (fun D ↦ IsDenseIn N S D.val → ZFSet.pair p.s p.F ∈ D.val)
    fun D ↦ IsDenseIn N' S' D.val → ZFSet.pair p.s' p.F' ∈ D.val
  obtain ⟨T, hT0, hTl, hTt⟩ := exists_seq_of_tasks (Le := Le) (P := P) (fun _ ↦ ⟨.refl, .refl⟩)
    (fun a b c h h' ↦ ⟨h.1.trans h'.1, h.2.trans h'.2⟩) (by
      rintro (D | D) ⟨s, F, s', F', hs, hF, hs', hF', he⟩
      · by_cases hd : IsDenseIn N S D.val
        · obtain ⟨b, hb, H, hH, h1, h2, b', hb', h3, h4⟩ :=
            h.exists_step hS hS' D.property hd hs hF hs' hF' he
          exact ⟨⟨b, H, b', F', hb, hH, hb', hF', h4⟩, ⟨h2, h3⟩, fun _ ↦ h1⟩
        · exact ⟨_, ⟨.refl, .refl⟩, fun h ↦ (hd h).elim⟩
      · by_cases hd : IsDenseIn N' S' D.val
        · obtain ⟨b, hb, H, hH, h1, h2, b', hb', h3, h4⟩ :=
            h.symm.exists_step hS' hS D.property hd hs' hF' hs hF fun x hx ↦ (he x hx).symm
          exact ⟨⟨b', F, b, H, hb', hF, hb, hH, fun x hx ↦ (h4 x hx).symm⟩, ⟨h3, h2⟩, fun _ ↦ h1⟩
        · exact ⟨_, ⟨.refl, .refl⟩, fun h ↦ (hd h).elim⟩)
    ⟨a, F, a', F', ha, hF, ha', hF', haa⟩
  let X := ZFSet.sep (fun x ↦ ∃ n, x ∈ (T n).s) (aleph1In N)
  let X' := ZFSet.sep (fun x ↦ ∃ n, x ∈ (T n).s') (aleph1In N')
  have hX (x : ZFSet.{u}) : x ∈ X ↔ ∃ n, x ∈ (T n).s := ZFSet.mem_sep.trans
    ⟨And.right, fun ⟨n, hn⟩ ↦ ⟨(mem_freeParts.mp (T n).s_mem).2.1 hn, n, hn⟩⟩
  have hX' (x : ZFSet.{u}) : x ∈ X' ↔ ∃ n, x ∈ (T n).s' := ZFSet.mem_sep.trans
    ⟨And.right, fun ⟨n, hn⟩ ↦ ⟨(mem_freeParts.mp (T n).s'_mem).2.1 hn, n, hn⟩⟩
  obtain ⟨h1, h2⟩ := isFreeReal_of_seq (N := N) (S := S) (fun n ↦ (T n).s_mem)
    (fun n ↦ (T n).F_mem) (fun m n hmn ↦ (hTl m n hmn).1) (fun D hD hd ↦ by
      obtain ⟨n, hn⟩ := hTt (.inl ⟨D, hD⟩)
      exact ⟨n, hn hd⟩) hX
  obtain ⟨h3, h4⟩ := isFreeReal_of_seq (N := N') (S := S') (fun n ↦ (T n).s'_mem)
    (fun n ↦ (T n).F'_mem) (fun m n hmn ↦ (hTl m n hmn).2) (fun D hD hd ↦ by
      obtain ⟨n, hn⟩ := hTt (.inr ⟨D, hD⟩)
      exact ⟨n, hn hd⟩) hX'
  have h5 := h2 0
  have h6 := h4 0
  rw [hT0] at h5 h6
  exact ⟨X, X', h1, h3, h5, h6, fun x hx ↦ (hX x).trans
    ((exists_congr fun n ↦ (T n).eq x hx).trans (hX' x).symm)⟩

end Step

/-- The conditions which contain the free set `X`, for a copy of the poset. -/
@[expose] noncomputable def freeSet (N : Set ZFSet.{u}) [TransitiveModel N] (S O e X : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun ζ ↦ ∃ s ∈ freeParts N S, ∃ F ∈ promises N S,
    ZFSet.pair ζ (ZFSet.pair s F) ∈ e ∧ Sits X s F) O

/-- The conditions which contain a generic free set form a generic filter. -/
theorem IsFreeReal.isGenericSet {N : Set ZFSet.{u}} [TransitiveModel N] {S R O e X : ZFSet.{u}}
    (hX : IsFreeReal N S X) (hS : S ∈ N) (hc : IsCopy (freeParts N S) (promises N S) R O e)
    (hO : O ∈ N) (hR : R ⊆ ZFSet.prod O O) (he : e ∈ N) :
    Hechler.IsGenericSet N O R (freeSet N S O e X) := by
  have hA := freeParts_mem hS
  have hP := promises_mem hS
  have hB := boundedSets_mem hS
  refine ⟨ZFSet.sep_subset, ?_, fun ξ hξ η hξη ↦ ?_, fun ξ hξ η hη ↦ ?_, fun D hD hd ↦ ?_⟩
  · obtain ⟨_, h0, rfl, h1, h2, h3⟩ := hc.zero
    exact ZFSet.mem_sep.mpr ⟨h0, ∅, h1, ∅, h2, h3, ZFSet.empty_subset _,
      fun _ _ _ z hz ↦ (ZFSet.notMem_empty z hz).elim⟩
  · obtain ⟨hξO, s, hs, F, hF, h1, h2⟩ := ZFSet.mem_sep.mp hξ
    have hηO := (ZFSet.pair_mem_prod.mp (hR hξη)).2
    obtain ⟨t, ht, H, hH, h3⟩ := hc.total η hηO
    have h4 := (hc.le_iff ξ hξO η hηO s hs t ht F hF H hH h1 h3).mp hξη
    refine ZFSet.mem_sep.mpr ⟨hηO, t, ht, H, hH, h3, h4.1.trans h2.1, fun α hα hαt z hz ↦ ?_⟩
    by_cases hαs : α ∈ s
    exacts [h4.2.2 α hαs hαt z hz, h2.2 α hα hαs z (h4.2.1 hz)]
  · obtain ⟨hξO, s, hs, F, hF, h1, h2⟩ := ZFSet.mem_sep.mp hξ
    obtain ⟨hηO, t, ht, H, hH, h3, h4⟩ := ZFSet.mem_sep.mp hη
    obtain ⟨-, -, hsf, -⟩ := mem_freeParts.mp hs
    obtain ⟨-, -, htf, -⟩ := mem_freeParts.mp ht
    obtain ⟨r, hr, hrX, hrm⟩ := hX.finite _ (hsf.union htf) (by
      rintro x (hx | hx)
      exacts [h2.1 hx, h4.1 hx])
    obtain ⟨hFN, hFB, hFf⟩ := (mem_promises hB).mp hF
    obtain ⟨hHN, hHB, hHf⟩ := (mem_promises hB).mp hH
    have hFH : F ∪ H ∈ promises N S := (mem_promises hB).mpr ⟨union_mem hFN hHN,
      fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hFB ·) (hHB ·),
      (hFf.union hHf).subset fun x hx ↦ ZFSet.mem_union.mp hx⟩
    obtain ⟨ζ, hζ, h5⟩ := hc.surj r hr _ hFH
    refine ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, r, hr, _, hFH, h5, hrX, fun α hα hαr z hz ↦ ?_⟩,
      (hc.le_iff ζ hζ ξ hξO r hr s hs _ hFH F hF h5 h1).mpr ⟨fun x hx ↦ hrm x (.inl hx),
        fun x hx ↦ ZFSet.mem_union.mpr (.inl hx), fun α hα ↦ h2.2 α (hrX hα)⟩,
      (hc.le_iff ζ hζ η hηO r hr t ht _ hFH H hH h5 h3).mpr ⟨fun x hx ↦ hrm x (.inr hx),
        fun x hx ↦ ZFSet.mem_union.mpr (.inr hx), fun α hα ↦ h4.2 α (hrX hα)⟩⟩
    rcases ZFSet.mem_union.mp hz with hz | hz
    · exact h2.2 α hα (fun h ↦ hαr (hrm α (.inl h))) z hz
    · exact h4.2 α hα (fun h ↦ hαr (hrm α (.inr h))) z hz
  · let D' := ZFSet.sep (fun p ↦ ∃ ζ ∈ D, ζ ∈ O ∧ ZFSet.pair ζ p ∈ e)
      (ZFSet.prod (freeParts N S) (promises N S))
    have hD' : D' ∈ N := by
      refine sep_mem_of_definable ?_ (prod_mem hA hP)
      zfdef
    obtain ⟨t, ht, H, hH, h1, h2⟩ := hX.meets D' hD' fun s hs F hF ↦ by
      obtain ⟨ξ, hξ, h1⟩ := hc.surj s hs F hF
      obtain ⟨η, hη, h2⟩ := hd ξ hξ
      have hηO := (ZFSet.pair_mem_prod.mp (hR h2)).1
      obtain ⟨t, ht, H, hH, h3⟩ := hc.total η hηO
      exact ⟨t, ht, H, hH, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hH⟩, η, hη, hηO, h3⟩,
        (hc.le_iff η hηO ξ hξ t ht s hs H hH F hF h3 h1).mp h2⟩
    obtain ⟨-, ζ, hζ, hζO, h3⟩ := ZFSet.mem_sep.mp h1
    exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζO, t, ht, H, hH, h3, h2⟩, hζ⟩

end TopologyByExample.Forcing.FreePoset
