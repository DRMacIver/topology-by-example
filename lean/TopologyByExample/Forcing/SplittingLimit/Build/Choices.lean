/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Circles

/-!
# Two colours at each fixed depth

At fixed depth k only finitely many other records can prohibit witnesses. Each of them
costs at most n points from the nth block, for all large n. We require the chosen fibres
also to lie inside the record's own shrinking neighbourhood at all times, including the
first few blocks. This will keep different records from accumulating away from the split.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {w r q k n m x y : ZFSet.{u}}

/-- All the chosen points, regardless of colour. -/
def both (w : ZFSet.{u}) := fst w ∪ snd w

theorem both_pack {A B : ZFSet.{u}} : both (ZFSet.pair A B) = A ∪ B := by
  rw [both, fst_pair, snd_pair]

namespace Scene

variable (C : Scene V)

/-- The set of pairs from which we choose. -/
def options := ZFSet.prod (powersetIn V (powersetIn V C.a)) (powersetIn V (powersetIn V C.a))

/-- The conditions on a pair of sets at every index. -/
def Initial (r n w : ZFSet.{u}) : Prop :=
  (∀ x ∈ fst w, x ∉ snd w) ∧
    ∀ x ∈ both w, x ∈ block r n ∧ Inside C.K (low r) x (C.ball (apply C.g r))

/-- At depth k we ask for kn points on each side, each having the whole fibre
inside the k-th neighbourhood and avoiding the first k higher records. -/
def Depth (r n k w : ZFSet.{u}) : Prop :=
  Many V k n (fst w) ∧ Many V k n (snd w) ∧ ∀ x ∈ both w,
    Inside C.K (low r) x (C.ball k) ∧ ∀ q ∈ C.higher r k, ¬ Occurs q (low r) x

theorem options_mem : C.options ∈ V :=
  prod_mem (powersetIn_mem (powersetIn_mem C.am)) (powersetIn_mem (powersetIn_mem C.am))

theorem initial_empty (r n : ZFSet.{u}) :
    ∃ w ∈ C.options, C.Initial r n w := by
  have hm : ∅ ∈ powersetIn V (powersetIn V C.a) :=
    (mem_powersetIn (powersetIn_mem C.am)).mpr ⟨empty_mem V, ZFSet.empty_subset _⟩
  refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hm, hm⟩, ?_⟩
  simp [Initial, both_pack, fst_pair]

theorem depth_mono (hn : n ∈ ZFSet.omega) (hk : k ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega)
    (hle : m ⊆ k) (hw : w ∈ C.options) (hi : C.Initial r n w)
    (hr : r ∈ C.R) (hd : C.Depth r n k w) : C.Depth r n m w := by
  have hf := (C.act.sound r hr).finite (C.row_mem hr) hn
  have hb : {x | x ∈ both w}.Finite := hf.subset fun _ hx ↦ (hi.2 _ hx).1
  have hm' := trans C.options_mem hw
  have ht {X : ZFSet.{u}} (hx : X ∈ V) (hs : X ⊆ both w) (he : Many V k n X) :
      Many V m n X := by
    have hxf : {x | x ∈ X}.Finite := hb.subset fun _ h ↦ hs h
    exact (many_iff hm hn hx hxf).mpr
      ((Nat.mul_le_mul_right _ (num_le_num hm hk hle)).trans ((many_iff hk hn hx hxf).mp he))
  exact ⟨ht (fst_mem hm') (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hd.1,
    ht (snd_mem hm') (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hd.2.1,
    fun x hx ↦ ⟨fun y hy he ↦ C.ball_mono hle ((hd.2.2 x hx).1 y hy he),
      fun q hq ↦ (hd.2.2 x hx).2 q (C.higher_mono hle hq)⟩⟩

private theorem enough_good (hr : r ∈ C.R) (hk : k ∈ ZFSet.omega) (l : ℕ) :
    Late (fun n ↦ l * num n ≤ num (good C.K r (C.ball k) n)) := by
  have hb := C.ball_basic hk
  have hh : Meets C.K (high r) (pin r) (C.ball k) :=
    ⟨C.s, C.hit, C.relevant r hr, hits_self⟩
  refine (C.act.grows r hr _ hb hh _ (zfNat_mem_omega l)).mono fun n hn h ↦ ?_
  have hmf := good_mem C.km (C.row_mem hr) (trans (basic_mem C.am) hb) hn
  have hf := (C.act.sound r hr).good_finite (K := C.K) (U := C.ball k) (C.row_mem hr) hn
  have h' := (many_iff (zfNat_mem_omega l) hn hmf hf).mp h
  rwa [nat_num] at h'

private theorem few_lost (hr : r ∈ C.R) (hk : k ∈ ZFSet.omega) :
    Late (fun n ↦ ∀ q ∈ C.higher r k, num (lost r q n) ≤ num n) := by
  refine late_fin (C.higher_finite hk) fun q hq ↦ ?_
  obtain ⟨hw, hn, hle⟩ := C.mem_higher.mp hq
  have hq := (mem_window.mp hw).1
  have hs := C.act.sound r hr
  have ht := (C.relevant r hr).related (C.relevant q hq) hs (C.act.sound q hq) hle
  exact (C.act.sparse r hr q hq hn hle ht).mono fun n hi hl ↦
    (thin_iff hi (lost_mem (C.row_mem hr) (C.row_mem hq) hi)
      (hs.lost_finite (C.row_mem hr) hi)).mp hl

private theorem in_cube (hr : r ∈ C.R) (hn : n ∈ ZFSet.omega)
    (hx : x ∈ block r n) : x ∈ powersetIn V C.a := by
  have hs := C.act.sound r hr
  exact (mem_powersetIn C.am).mpr ⟨trans (block_mem (C.row_mem hr) hn) hx,
    fun _ h ↦ hs.sub (hs.below (C.row_mem hr) hn hx h)⟩

theorem depth_exists (hr : r ∈ C.R) (hk : k ∈ ZFSet.omega) :
    Late (fun n ↦ ∃ w ∈ C.options, C.Initial r n w ∧ C.Depth r n k w) := by
  let I := C.higher r k
  let j := apply C.g r
  obtain ⟨u, hu, hku, hju⟩ : ∃ u ∈ ZFSet.omega, k ⊆ u ∧ j ⊆ u :=
    ((late_subset hk).and (late_subset (C.num_omega hr))).exists
  have hg := C.enough_good hr hu (num k + num k + num I)
  refine (hg.and (C.few_lost hr hk)).mono fun n hn h ↦ ?_
  let S := good C.K r (C.ball u) n
  have hsm : S ∈ V := good_mem C.km (C.row_mem hr) (trans (basic_mem C.am)
    (C.ball_basic hu)) hn
  have hsf : {x | x ∈ S}.Finite := (C.act.sound r hr).good_finite (C.row_mem hr) hn
  have hb : num k * num n + num k * num n + num I * num n ≤ num S := by
    rw [← Nat.add_mul, ← Nat.add_mul]
    exact h.1
  have hf := C.higher_finite (r := r) hk
  obtain ⟨A, hA, B, hB, ha, hb, hd, he⟩ := choose_two hsf (fun _ hx ↦ trans hsm hx) hf
    (fun q ↦ Occurs q (low r)) (num n) (num k * num n) (fun q hq ↦
      le_trans (Set.ncard_le_ncard (fun _ hx ↦ mem_lost.mpr
      ⟨(mem_good.mp hx.1).1, hx.2⟩)
      ((C.act.sound r hr).lost_finite (q := q) (C.row_mem hr) hn)) (h.2 q hq)) hb
  have hs : ∀ x ∈ A ∪ B, x ∈ block r n := fun x hx ↦ (mem_good.mp (he x hx).1).1
  have ha' : A ⊆ block r n := fun _ hx ↦ hs _ (ZFSet.mem_union.mpr (.inl hx))
  have hb' : B ⊆ block r n := fun _ hx ↦ hs _ (ZFSet.mem_union.mpr (.inr hx))
  have hp {L} (hm : L ∈ V) (hl : L ⊆ block r n) : L ∈ powersetIn V (powersetIn V C.a) :=
    (mem_powersetIn (powersetIn_mem C.am)).mpr ⟨hm, fun _ hx ↦ C.in_cube hr hn (hl hx)⟩
  have hh := (C.act.sound r hr).finite (C.row_mem hr) hn
  refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hp hA ha', hp hB hb'⟩, ?_, ?_⟩
  · rw [Initial, fst_pair, snd_pair, both_pack]
    exact ⟨hd, fun x hx ↦ ⟨hs _ hx, fun y hy hey ↦
      C.ball_mono hju ((mem_good.mp (he x hx).1).2 y hy hey)⟩⟩
  rw [Depth, fst_pair, snd_pair, both_pack]
  exact ⟨(many_iff hk hn hA (hh.subset fun _ h ↦ ha' h)).mpr ha.ge,
    (many_iff hk hn hB (hh.subset fun _ h ↦ hb' h)).mpr hb.ge,
    fun x hx ↦ ⟨fun y hy hey ↦ C.ball_mono hku ((mem_good.mp (he x hx).1).2 y hy hey),
      (he x hx).2⟩⟩

end Scene

end TopologyByExample.Forcing.SplittingLimit.Build
