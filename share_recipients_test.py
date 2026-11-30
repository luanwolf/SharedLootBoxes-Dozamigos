"""Who still needs a crate after the vanilla pickup queues one player."""

def extra_recipients(before, after):
    if list(before) == list(after):
        return []
    return [i for i, (old, new) in enumerate(zip(before, after)) if old == new]


assert extra_recipients([0, 0], [1, 0]) == [1]
assert extra_recipients([1, 0], [1, 1]) == [0]
assert extra_recipients([0, 0], [0, 0]) == []
assert extra_recipients([2, 2, 2, 2], [2, 3, 2, 2]) == [0, 2, 3]
assert extra_recipients([0], [1]) == []
print("ok")
